import 'dart:convert';

import 'package:birdbreeder/services/web_update/web_update_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  late String deployed;
  late int requests;
  late bool online;

  WebUpdateCubit cubit() => WebUpdateCubit(
        versionUrl: Uri.parse('https://app.example/version.json'),
        client: MockClient((request) async {
          requests++;
          expect(request.url.queryParameters, contains('t'));
          if (!online) throw http.ClientException('offline');
          return http.Response(
            jsonEncode({'version': deployed, 'build_number': '1'}),
            200,
          );
        }),
      );

  setUp(() {
    deployed = '1.20.0';
    requests = 0;
    online = true;
  });

  test('stays quiet while the deployed version is the running one', () async {
    final updates = cubit();
    await updates.start(followLifecycle: false);
    await updates.check();

    expect(updates.state, isFalse);
    expect(requests, 2);
    await updates.close();
  });

  test('announces a newer deployment', () async {
    final updates = cubit();
    await updates.start(followLifecycle: false);
    deployed = '1.21.0';
    await updates.check();

    expect(updates.state, isTrue);
    await updates.close();
  });

  test('a failed check is no update, and the next one still works', () async {
    online = false;
    final updates = cubit();
    await updates.start(followLifecycle: false);
    online = true;
    await updates.check();
    expect(updates.state, isFalse, reason: 'the first answer is the baseline');

    online = false;
    await updates.check();
    expect(updates.state, isFalse);

    online = true;
    deployed = '1.21.0';
    await updates.check();
    expect(updates.state, isTrue);
    await updates.close();
  });
}
