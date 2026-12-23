import 'dart:convert';

import 'package:birdbreeder/services/account/supabase_account_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() {
  test('the account is deleted in Frankfurt', () async {
    final requests = <http.BaseRequest>[];
    final client = SupabaseClient(
      'http://localhost',
      'key',
      authOptions: const AuthClientOptions(
        autoRefreshToken: false,
        authFlowType: AuthFlowType.implicit,
      ),
      httpClient: MockClient((request) async {
        requests.add(request);
        return http.Response('{}', 200, request: request);
      }),
    );
    addTearDown(client.dispose);
    await client.auth.setInitialSession(_session());

    await SupabaseAccountService(client).deleteAccount();

    final deletion = requests
        .singleWhere((request) => request.url.path.endsWith('/account-delete'));
    expect(deletion.headers['x-region'], 'eu-central-1');
  });
}

String _session() {
  final expiresAt =
      DateTime.now().add(const Duration(hours: 1)).millisecondsSinceEpoch ~/
          1000;
  String part(Object json) =>
      base64Url.encode(utf8.encode(jsonEncode(json))).replaceAll('=', '');
  return jsonEncode({
    'access_token': '${part({'alg': 'HS256', 'typ': 'JWT'})}'
        '.${part({'sub': 'u1', 'exp': expiresAt})}.c2ln',
    'refresh_token': 'refresh',
    'token_type': 'bearer',
    'expires_in': 3600,
    'expires_at': expiresAt,
    'user': {
      'id': 'u1',
      'aud': 'authenticated',
      'app_metadata': <String, dynamic>{},
      'user_metadata': <String, dynamic>{},
      'created_at': '2026-01-01T00:00:00Z',
    },
  });
}
