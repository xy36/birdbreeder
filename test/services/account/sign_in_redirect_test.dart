import 'package:birdbreeder/services/account/sign_in_redirect.dart';
import 'package:birdbreeder/services/transfer/transfer_links.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('the web app continues on its start page', () {
    expect(
      webSignInReturn(
        Uri.parse('https://app.example.org/account/sign-in?a=b#c'),
      ),
      Uri.parse('https://app.example.org/'),
    );
  });

  test('the web app continues on the transfer it was opened for', () {
    expect(
      webSignInReturn(
        Uri.parse('https://app.example.org/transfer/ABCDEFGHJK'),
      ),
      Uri.parse('https://app.example.org/transfer/ABCDEFGHJK'),
    );
  });

  test('coming back to the app is no transfer', () {
    expect(transferCodeFrom('$appSignInReturn?code=ABCDEFGHJK'), isNull);
  });

  test('reads the ways to sign in that are switched on', () async {
    final providers = await fetchSignInProviders(
      'https://db.example.org',
      {'apikey': 'key'},
      client: MockClient((request) async {
        expect(request.url.path, '/auth/v1/settings');
        expect(request.headers['apikey'], 'key');
        return http.Response(
          '{"external":{"email":true,"google":true,"apple":false}}',
          200,
        );
      }),
    );
    expect(providers, {'email', 'google'});
  });

  test('a server error is no answer', () {
    expect(
      fetchSignInProviders(
        'https://db.example.org',
        const {},
        client: MockClient((_) async => http.Response('', 500)),
      ),
      throwsA(isA<http.ClientException>()),
    );
  });
}
