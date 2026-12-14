@Tags(['supabase'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:birdbreeder/services/database/app_database.dart';
import 'package:birdbreeder/services/sync/sync_engine.dart';
import 'package:birdbreeder/services/sync/sync_transport.dart';
import 'package:birdbreeder/services/sync/sync_values.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';

import '../../fixtures/large_flock.dart';
import '../../fixtures/test_repositories.dart';
import 'sync_device.dart';

/// The sync prototype against a real, local Supabase (Phase 0, gate G1).
///
/// Run `supabase start`, then
/// `SUPABASE_URL=… SUPABASE_ANON_KEY=… flutter test --tags supabase`.
final String? _url = Platform.environment['SUPABASE_URL'];
final String? _anonKey = Platform.environment['SUPABASE_ANON_KEY'];

Future<String> _signUp() async {
  final response = await http.post(
    Uri.parse('$_url/auth/v1/signup'),
    headers: {'apikey': _anonKey!, 'Content-Type': 'application/json'},
    body: jsonEncode({
      'email': 'sync-${const Uuid().v4()}@example.com',
      'password': 'prototype-${const Uuid().v4()}',
    }),
  );
  expect(response.statusCode, 200, reason: response.body);
  return (jsonDecode(response.body) as Map)['access_token'] as String;
}

Future<SyncTransport> _account() async {
  final token = await _signUp();
  return SupabaseRpcTransport(
    baseUrl: _url!,
    anonKey: _anonKey!,
    accessToken: () async => token,
  );
}

Future<String> _workspaceOf(AppDatabase db) async =>
    (await db.customSelect('SELECT id FROM workspaces').getSingle()).data['id']
        as String;

/// Rows of [table] in the server's form, so local storage quirks such as
/// dates kept as text in old databases compare equal.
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

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final skip = _url == null || _anonKey == null
      ? 'SUPABASE_URL and SUPABASE_ANON_KEY are not set'
      : null;

  test(
    'two devices of one account converge through the server',
    () async {
      final transport = await _account();
      final ws = const Uuid().v7();
      await transport.link(ws);
      final a = await SyncDevice.open(
        name: 'a',
        workspaceId: ws,
        transport: transport,
      );
      final b = await SyncDevice.open(
        name: 'b',
        workspaceId: ws,
        transport: transport,
      );

      await a.writeBird('bird-1', {
        'ringnumber': 'DE 1',
        'cage': 'c1',
        'hatched_at': DateTime.utc(2025, 5, 6).millisecondsSinceEpoch,
        'is_external': 0,
        'asking_price': 12.5,
      });
      await a.engine.sync();
      await b.engine.sync();

      a.tick();
      await a.writeBird('bird-1', {'ringnumber': 'DE 2'});
      b.tick();
      await b.writeBird('bird-1', {'cage': 'c2'});
      await a.engine.sync();
      await b.engine.sync();
      await a.engine.sync();

      expect(await a.rows('birds'), await b.rows('birds'));
      final bird = await b.bird('bird-1');
      expect(bird?['ringnumber'], 'DE 2');
      expect(bird?['cage'], 'c2');
      expect(
        bird?['hatched_at'],
        DateTime.utc(2025, 5, 6).millisecondsSinceEpoch,
      );
      expect(bird?['asking_price'], 12.5);
    },
    skip: skip,
  );

  test(
    'a schema 8 database from v1.18 uploads without loss (K2)',
    () async {
      final work = Directory.systemTemp.createTempSync('k2');
      addTearDown(() => work.deleteSync(recursive: true));
      final archive = ZipDecoder().decodeBytes(
        File('test/fixtures/backups/v1_18.bbb.zip').readAsBytesSync(),
      );
      final file = File('${work.path}/v1_18.sqlite')
        ..writeAsBytesSync(
          archive.findFile('db/birdbreeder.sqlite')!.content as List<int>,
        );
      final migrated = AppDatabase.forTesting(NativeDatabase(file));
      final ws = await _workspaceOf(migrated);

      final transport = await _account();
      await transport.link(ws);
      final old = await SyncDevice.open(
        name: 'old',
        workspaceId: ws,
        transport: transport,
        database: migrated,
      );
      final tracked = await old.engine.trackAll();
      await old.engine.push();
      final fresh = await SyncDevice.open(
        name: 'fresh',
        workspaceId: ws,
        transport: transport,
      );
      await fresh.engine.pull();

      expect(tracked, greaterThan(18));
      for (final table in syncTables) {
        expect(
          await _serverForm(fresh, table),
          await _serverForm(old, table),
          reason: table,
        );
      }
      await migrated.close();
    },
    skip: skip,
  );

  test(
    'first upload and download of 1,000 birds and 3,000 photos (K5)',
    () async {
      final flock = LargeFlock.build(birds: 1000, images: 3000);
      final source = AppDatabase.forTesting(NativeDatabase.memory());
      await TestRepositories(source).seed(flock.resources);
      final ws = await _workspaceOf(source);
      final transport = await _account();
      await transport.link(ws);
      final uploader = await SyncDevice.open(
        name: 'up',
        workspaceId: ws,
        transport: transport,
        database: source,
      );
      final downloader = await SyncDevice.open(
        name: 'down',
        workspaceId: ws,
        transport: transport,
      );

      final upload = Stopwatch()..start();
      final rows = await uploader.engine.trackAll();
      await uploader.engine.push();
      upload.stop();
      final download = Stopwatch()..start();
      final pulled = await downloader.engine.pull();
      download.stop();

      // Printed for the G1 record; the bound only guards against regressions.
      // ignore: avoid_print
      print('K5: $rows rows, upload ${upload.elapsedMilliseconds} ms, '
          'download ${download.elapsedMilliseconds} ms');
      expect(pulled, rows);
      expect((await downloader.rows('birds')).length, 1000);
      expect((await downloader.rows('bird_images')).length, 3000);
      expect(
        upload.elapsed + download.elapsed,
        lessThan(
          const Duration(minutes: 2),
        ),
      );
    },
    skip: skip,
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
