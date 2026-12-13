import 'dart:math';

import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:birdbreeder/services/sync/sync_values.dart';

import 'sync_device.dart';

/// Fields the scenario edits, with a generator for a new value each.
final _editable = <String, Object? Function(Random)>{
  'ringnumber': (r) => 'DE ${r.nextInt(1000)}',
  'cage': (r) => r.nextBool() ? 'cage-${r.nextInt(5)}' : null,
  'notes': (r) => 'note ${r.nextInt(100000)}',
  'sex': (r) => const ['male', 'female', 'unknown'][r.nextInt(3)],
  'asking_price': (r) => r.nextInt(5000) / 10,
  'hatched_at': (r) => DateTime.utc(2025, 1 + r.nextInt(12), 1 + r.nextInt(28))
      .millisecondsSinceEpoch,
};

/// One random, reproducible run of several devices against a server (B-75).
///
/// Devices create, edit, trash and restore birds, add and remove photos, go
/// offline and come back, with skewed and jumping clocks. In the end every
/// device syncs until nothing moves, and [run] checks:
///
/// - every device and the server hold the same rows;
/// - per field the write with the newest stamp won (B-16);
/// - no live photo hangs on a trashed bird (B-16a).
class ConvergenceScenario {
  /// Prepares the run for [seed] with [steps] random actions.
  ConvergenceScenario({
    required this.seed,
    required this.steps,
    required this.transport,
    required this.workspaceId,
    this.deviceCount = 3,
  }) : _random = Random(seed);

  /// Seed that makes the run repeatable.
  final int seed;

  /// Number of random actions.
  final int steps;

  /// Server connection shared by all devices of the account.
  final SyncTransport transport;

  /// The Bestand all devices synchronize.
  final String workspaceId;

  /// Number of simulated devices.
  final int deviceCount;

  final Random _random;
  final _winners = <(String, String, String), (String, Object?)>{};
  final _authors = <(String, String, String), SyncDevice>{};
  SyncDevice? _writing;
  String? _failure;
  final _devices = <SyncDevice>[];
  final _offline = <SyncDevice>{};
  var _next = 0;

  /// Runs the scenario; returns a description of the first broken rule, or
  /// null when every rule holds.
  Future<String?> run() async {
    final base = DateTime.utc(2026, 6);
    for (var i = 0; i < deviceCount; i++) {
      _devices.add(
        await SyncDevice.open(
          name: 'd$i',
          workspaceId: workspaceId,
          transport: transport,
          start: base.add(Duration(milliseconds: _random.nextInt(6000) - 3000)),
          onTrack: _remember,
        ),
      );
    }
    final observer = await SyncDevice.open(
      name: 'observer',
      workspaceId: workspaceId,
      transport: transport,
    );
    try {
      for (var step = 0; step < steps && _failure == null; step++) {
        final device = _devices[_random.nextInt(deviceCount)];
        _writing = device;
        await _step(device);
      }
      _writing = null;
      if (_failure != null) return _failure;
      _offline.clear();
      await _settle();
      await observer.engine.pull();
      return await _check(observer);
    } finally {
      for (final device in [..._devices, observer]) {
        await device.db.close();
      }
    }
  }

  void _remember(SyncChange change) {
    for (final MapEntry(key: field, value: stamp) in change.stamps.entries) {
      final key = (change.table, change.id, field);
      final known = _winners[key];
      if (known == null || stamp.compareTo(known.$1) > 0) {
        _winners[key] = (stamp, change.fields[field]);
        if (_writing != null) _authors[key] = _writing!;
      }
    }
  }

  Future<void> _step(SyncDevice device) async {
    _moveClock(device);
    final roll = _random.nextInt(100);
    switch (roll) {
      case < 20:
        await _createBird(device);
      case < 50:
        await _editBird(device);
      case < 58:
        await _trashBird(device);
      case < 63:
        await _restoreBird(device);
      case < 75:
        await _addImage(device);
      case < 80:
        await _removeImage(device);
      case < 88:
        if (!_offline.remove(device)) _offline.add(device);
      default:
        if (_offline.contains(device)) return;
        // Push and pull also run alone: a pull may meet unsent changes.
        await switch (_random.nextInt(3)) {
          0 => device.engine.push(),
          1 => device.engine.pull(),
          _ => device.engine.sync(),
        };
        await _checkOwnWrites(device);
    }
  }

  void _moveClock(SyncDevice device) {
    if (_random.nextInt(50) == 0) {
      device.tick(const Duration(seconds: -2));
    } else {
      device.tick(Duration(milliseconds: _random.nextInt(30)));
    }
  }

  String _stampNow(SyncDevice device) =>
      toServerValue('deleted', device.clock.now.millisecondsSinceEpoch)!
          as String;

  Future<List<Map<String, Object?>>> _rows(
    SyncDevice device,
    String table, {
    bool? deleted,
  }) async =>
      [
        for (final row in (await device.rows(table)).values)
          if (deleted == null || (row['deleted'] != null) == deleted) row,
      ];

  Future<Map<String, Object?>?> _pick(
    SyncDevice device,
    String table, {
    bool? deleted,
  }) async {
    final rows = await _rows(device, table, deleted: deleted);
    return rows.isEmpty ? null : rows[_random.nextInt(rows.length)];
  }

  Future<void> _createBird(SyncDevice device) => device.writeBird(
        'b${_next++}',
        {for (final field in _editable.keys) field: _editable[field]!(_random)},
      );

  Future<void> _editBird(SyncDevice device) async {
    final bird = await _pick(device, 'birds');
    if (bird == null) return;
    final fields = _editable.keys.toList()..shuffle(_random);
    await device.writeBird(bird['id']! as String, {
      for (final field in fields.take(1 + _random.nextInt(2)))
        field: _editable[field]!(_random),
    });
  }

  /// Moves a bird and its photos to the trash, as `TrashService` does.
  Future<void> _trashBird(SyncDevice device) async {
    final bird = await _pick(device, 'birds', deleted: false);
    if (bird == null) return;
    final stamp = _stampNow(device);
    await device.writeBird(bird['id']! as String, {'deleted': stamp});
    for (final image in await _rows(device, 'bird_images', deleted: false)) {
      if (image['bird'] == bird['id']) {
        await device.write('bird_images', image['id']! as String, {
          'deleted': stamp,
        });
      }
    }
  }

  /// Restores a bird with the photos trashed together with it.
  Future<void> _restoreBird(SyncDevice device) async {
    final bird = await _pick(device, 'birds', deleted: true);
    if (bird == null) return;
    await device.writeBird(bird['id']! as String, {'deleted': null});
    for (final image in await _rows(device, 'bird_images', deleted: true)) {
      if (image['bird'] == bird['id'] && image['deleted'] == bird['deleted']) {
        await device.write('bird_images', image['id']! as String, {
          'deleted': null,
        });
      }
    }
  }

  Future<void> _addImage(SyncDevice device) async {
    final bird = await _pick(device, 'birds', deleted: false);
    if (bird == null) return;
    await device.write('bird_images', 'i${_next++}', {
      'bird': bird['id'],
      'hash': 'h${_random.nextInt(1 << 30)}',
      'position': _random.nextInt(5),
    });
  }

  Future<void> _removeImage(SyncDevice device) async {
    final image = await _pick(device, 'bird_images', deleted: false);
    if (image == null) return;
    await device.write('bird_images', image['id']! as String, {
      'deleted': _stampNow(device),
    });
  }

  /// A device that wrote the newest value of a field must still show it:
  /// a pull may not bring back an older value, not even for a while.
  Future<void> _checkOwnWrites(SyncDevice device) async {
    final rows = {
      for (final table in syncTables) table: await _serverForm(device, table),
    };
    for (final MapEntry(key: key, value: author) in _authors.entries) {
      if (author != device) continue;
      final (table, id, field) = key;
      final shown = rows[table]?[id]?[field];
      final newest = _winners[key]!.$2;
      if (shown != newest) {
        _failure ??= 'seed $seed: after a pull $table $id.$field shows '
            '$shown instead of its own newer $newest';
      }
    }
  }

  /// Syncs every device until a full round moves nothing.
  Future<void> _settle() async {
    for (var round = 0; round < 10; round++) {
      var moved = 0;
      for (final device in _devices) {
        moved += await device.engine.pending();
        moved += await device.engine.sync();
      }
      if (moved == 0) return;
    }
    throw StateError('seed $seed: sync did not settle after 10 rounds');
  }

  Future<String?> _check(SyncDevice observer) async {
    for (final table in syncTables) {
      final expected = await _serverForm(observer, table);
      for (final (index, device) in _devices.indexed) {
        final actual = await _serverForm(device, table);
        if (!_sameRows(expected, actual)) {
          return 'seed $seed: device d$index differs from the server in '
              '$table';
        }
      }
      for (final MapEntry(key: (tbl, id, field), value: (_, value))
          in _winners.entries) {
        if (tbl != table) continue;
        final stored = expected[id]?[field];
        if (stored != value) {
          return 'seed $seed: $table $id.$field is $stored, '
              'but the newest write was $value';
        }
      }
    }
    final birds = await observer.rows('birds');
    for (final image in (await observer.rows('bird_images')).values) {
      final bird = birds[image['bird']];
      if (image['deleted'] == null && bird?['deleted'] != null) {
        return 'seed $seed: live photo ${image['id']} on trashed bird '
            '${image['bird']}';
      }
    }
    return null;
  }

  Future<Map<String, Map<String, Object?>>> _serverForm(
    SyncDevice device,
    String table,
  ) async =>
      {
        for (final MapEntry(key: id, value: row)
            in (await device.rows(table)).entries)
          id: {
            for (final MapEntry(:key, :value) in row.entries)
              key: toServerValue(key, value),
          },
      };

  bool _sameRows(
    Map<String, Map<String, Object?>> a,
    Map<String, Map<String, Object?>> b,
  ) {
    if (a.length != b.length) return false;
    for (final MapEntry(key: id, value: row) in a.entries) {
      final other = b[id];
      if (other == null || other.length != row.length) return false;
      for (final MapEntry(:key, :value) in row.entries) {
        if (other[key] != value) return false;
      }
    }
    return true;
  }
}
