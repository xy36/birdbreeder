import 'package:birdbreeder/services/sync/sync_transport.dart';

/// In-memory stand-in for the server's `sync_push` and `sync_pull`.
///
/// It follows the same rules as the SQL functions: per field the newer
/// stamp wins, and every accepted change gets the next sequence number.
/// `supabase_sync_test.dart` checks that the real server agrees.
class FakeSyncServer implements SyncTransport {
  final _rows = <(String, String, String), _Row>{};
  int _seq = 0;
  int _purgedSeq = 0;

  /// Whether the Bestand was deleted on the server: every call is refused.
  bool gone = false;

  /// Forgets a record entirely, as the server's trash purge does; devices
  /// that last pulled before it must load the Bestand anew.
  void purge(String workspaceId, String table, String id) {
    final row = _rows.remove((workspaceId, table, id));
    if (row != null) _purgedSeq = ++_seq;
  }

  void _checkGone() {
    if (gone) {
      throw const SyncTransportException(
        'sync',
        403,
        '{"code":"42501","message":"not a member of w"}',
      );
    }
  }

  /// Rows of [workspaceId] in [table], as field maps.
  Map<String, Map<String, Object?>> rows(String workspaceId, String table) => {
        for (final MapEntry(key: (ws, tbl, id), :value) in _rows.entries)
          if (ws == workspaceId && tbl == table) id: Map.of(value.fields),
      };

  @override
  Future<void> link(String workspaceId) async {}

  @override
  Future<void> push(String workspaceId, List<SyncChange> changes) async {
    _checkGone();
    for (final change in changes) {
      final row = _rows.putIfAbsent(
        (workspaceId, change.table, change.id),
        _Row.new,
      );
      var taken = false;
      for (final MapEntry(key: column, value: value) in change.fields.entries) {
        final stamp = change.stamps[column]!;
        final stored = row.stamps[column];
        if (stored != null && stamp.compareTo(stored) <= 0) continue;
        row.fields[column] = value;
        row.stamps[column] = stamp;
        taken = true;
      }
      if (taken) row.seq = ++_seq;
    }
  }

  @override
  Future<SyncPage> pull(
    String workspaceId,
    int cursor, {
    int maxRows = 500,
    int? since,
  }) async {
    _checkGone();
    final start = since ?? cursor;
    if (start > 0 && start < _purgedSeq) {
      throw const SyncTransportException(
        'sync_pull',
        409,
        '{"code":"PT409","message":"resync required"}',
      );
    }
    final changed = [
      for (final MapEntry(key: (ws, table, id), :value) in _rows.entries)
        if (ws == workspaceId && value.seq > cursor) (table, id, value),
    ]..sort((a, b) => a.$3.seq.compareTo(b.$3.seq));
    final page = changed.take(maxRows).toList();
    return (
      changes: [
        for (final (table, id, row) in page)
          (
            table: table,
            id: id,
            fields: Map.of(row.fields),
            stamps: Map.of(row.stamps),
          ),
      ],
      cursor: page.isEmpty ? cursor : page.last.$3.seq,
    );
  }
}

class _Row {
  final fields = <String, Object?>{};
  final stamps = <String, String>{};
  int seq = 0;
}
