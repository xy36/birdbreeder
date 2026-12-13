@Tags(['supabase'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:birdbreeder/services/database/app_database.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

/// Drift and the server must describe the same tables (B-60).
///
/// Needs `SUPABASE_URL` and `SUPABASE_SERVICE_ROLE_KEY` of the local
/// Supabase; the service key only exists there and in CI.

/// Tables that stay on the device.
const _localTables = {'workspaces', 'pdf_header_profiles'};

/// Columns that never travel (see `SyncEngine`).
const _localColumns = {'user'};

/// Columns only the server keeps for sync.
const _serverColumns = {'field_ts', 'server_seq'};

/// Server types that hold a Drift type.
const _types = <DriftSqlType<Object>, Set<String>>{
  DriftSqlType.string: {'text'},
  DriftSqlType.int: {'bigint', 'integer'},
  DriftSqlType.double: {'double precision'},
  DriftSqlType.bool: {'boolean'},
  DriftSqlType.dateTime: {'timestamp with time zone'},
};

void main() {
  final url = Platform.environment['SUPABASE_URL'];
  final key = Platform.environment['SUPABASE_SERVICE_ROLE_KEY'];

  test(
    'the server has every synced Drift table with matching columns',
    () async {
      final response = await http.post(
        Uri.parse('$url/rest/v1/rpc/sync_schema'),
        headers: {
          'apikey': key!,
          'Authorization': 'Bearer $key',
          'Content-Type': 'application/json',
        },
        body: '{}',
      );
      expect(response.statusCode, 200, reason: response.body);
      final server = (jsonDecode(response.body) as Map).map(
        (table, columns) => MapEntry(
          table as String,
          Map<String, String>.from(columns as Map),
        ),
      );
      final db = AppDatabase.forTesting(NativeDatabase.memory());
      addTearDown(db.close);

      final local = {
        for (final table in db.allTables)
          if (!_localTables.contains(table.actualTableName))
            table.actualTableName: table,
      };
      expect(server.keys.toSet(), local.keys.toSet(), reason: 'tables');

      final problems = <String>[];
      for (final MapEntry(key: name, value: table) in local.entries) {
        final columns = server[name]!;
        final drift = {
          for (final column in table.$columns)
            if (!_localColumns.contains(column.name)) column.name: column,
        };
        for (final MapEntry(key: column, value: info) in drift.entries) {
          final type = columns[column];
          final expected = column == 'workspace_id'
              ? {'uuid'}
              : _types[info.type] ?? const <String>{};
          if (type == null) {
            problems.add('$name.$column is missing on the server');
          } else if (!expected.contains(type)) {
            problems.add('$name.$column is $type, Drift has ${info.type}');
          }
        }
        for (final column in columns.keys) {
          if (!drift.containsKey(column) && !_serverColumns.contains(column)) {
            problems.add('$name.$column exists only on the server');
          }
        }
      }
      expect(problems, isEmpty);
    },
    skip: url == null || key == null
        ? 'SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are not set'
        : null,
  );
}
