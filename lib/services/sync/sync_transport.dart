import 'dart:convert';

import 'package:http/http.dart' as http;

/// One row's changed fields, as the server's `sync_push` takes them.
typedef SyncChange = ({
  String table,
  String id,
  Map<String, Object?> fields,
  Map<String, String> stamps,
});

/// A page of changes from the server and the cursor to ask from next.
typedef SyncPage = ({List<SyncChange> changes, int cursor});

/// Talks to the sync endpoints of the server.
abstract interface class SyncTransport {
  /// Hands the local Bestand [workspaceId] to the signed-in account.
  Future<void> link(String workspaceId);

  /// Sends [changes] of [workspaceId]; the server keeps the newer fields.
  Future<void> push(String workspaceId, List<SyncChange> changes);

  /// Fetches up to [maxRows] rows changed after [cursor].
  ///
  /// [since] is the cursor this pull started from, before its first page:
  /// the server asks a device to load the Bestand anew only when that start
  /// lies before deletions it has since purged, not for later pages.
  Future<SyncPage> pull(
    String workspaceId,
    int cursor, {
    int maxRows = 500,
    int? since,
  });
}

/// Thrown when the server refuses or fails a sync call.
class SyncTransportException implements Exception {
  /// Creates the exception for [endpoint] with the server's answer.
  const SyncTransportException(this.endpoint, this.statusCode, this.body);

  /// The remote procedure that failed.
  final String endpoint;

  /// The HTTP status the server answered with.
  final int statusCode;

  /// The server's error body.
  final String body;

  @override
  String toString() => 'Sync call $endpoint failed ($statusCode): $body';
}

/// Calls the sync functions of a Supabase project over its REST API.
class SupabaseRpcTransport implements SyncTransport {
  /// Creates the transport for the project at [baseUrl].
  ///
  /// [accessToken] returns the signed-in user's current session token, so a
  /// refreshed session is used without a new transport; the public
  /// [anonKey] only identifies the project.
  SupabaseRpcTransport({
    required this.baseUrl,
    required this.anonKey,
    required this.accessToken,
    this.headers = const {},
    http.Client? client,
  }) : _client = client ?? http.Client();

  /// Root URL of the project, such as `http://127.0.0.1:54321`.
  final String baseUrl;

  /// Public key of the project.
  final String anonKey;

  /// Session token of the signed-in user, read before every call.
  final Future<String> Function() accessToken;

  /// Extra headers sent with every call, such as the app version.
  final Map<String, String> headers;
  final http.Client _client;

  @override
  Future<void> link(String workspaceId) =>
      _call('link_workspace', {'ws': workspaceId});

  @override
  Future<void> push(String workspaceId, List<SyncChange> changes) =>
      _call('sync_push', {
        'changes': [
          for (final change in changes)
            {
              'table': change.table,
              'workspace_id': workspaceId,
              'id': change.id,
              'fields': change.fields,
              'ts': change.stamps,
            },
        ],
      });

  @override
  Future<SyncPage> pull(
    String workspaceId,
    int cursor, {
    int maxRows = 500,
    int? since,
  }) async {
    final answer = await _call('sync_pull', {
      'ws': workspaceId,
      'cursor': cursor,
      'max_rows': maxRows,
      if (since != null) 'since': since,
    });
    if (answer is! Map<String, dynamic>) {
      throw SyncTransportException('sync_pull', 200, '$answer');
    }
    return (
      changes: [
        for (final row in answer['changes'] as List<dynamic>)
          _change(row as Map<String, dynamic>),
      ],
      cursor: (answer['cursor'] as num).toInt(),
    );
  }

  SyncChange _change(Map<String, dynamic> row) => (
        table: row['table'] as String,
        id: row['id'] as String,
        fields: Map<String, Object?>.from(row['fields'] as Map),
        stamps: Map<String, String>.from(row['ts'] as Map),
      );

  Future<Object?> _call(String endpoint, Map<String, Object?> body) async {
    final response = await _client.post(
      Uri.parse('$baseUrl/rest/v1/rpc/$endpoint'),
      headers: {
        ...headers,
        'apikey': anonKey,
        'Authorization': 'Bearer ${await accessToken()}',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );
    if (response.statusCode >= 300) {
      throw SyncTransportException(
        endpoint,
        response.statusCode,
        response.body,
      );
    }
    return response.body.isEmpty ? null : jsonDecode(response.body);
  }
}
