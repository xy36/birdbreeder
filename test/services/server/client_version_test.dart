import 'package:birdbreeder/services/server/client_version.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('an offline start in the browser uses the last known version', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    await ClientVersion.load(
      prefs,
      read: () async => PackageInfo(
        appName: '',
        packageName: '',
        version: '2.3.4',
        buildNumber: '',
      ),
    );

    final offline = await ClientVersion.load(
      prefs,
      read: () async => throw Exception('offline'),
    );
    expect(offline.version, '2.3.4');
  });

  test('sends version and platform as headers', () {
    const version = ClientVersion(version: '1.20.0', platform: 'android');

    expect(version.headers, {
      'x-birdbreeder-version': '1.20.0',
      'x-birdbreeder-platform': 'android',
    });
  });

  test('updates on Android through the Play Store', () {
    const version = ClientVersion(version: '1.20.0', platform: 'android');

    expect(version.storeUrl?.host, 'play.google.com');
    expect(version.storeUrl?.queryParameters['id'], 'com.xy36.birdbreeder');
  });

  test('has no store page on the web or without an App Store id', () {
    expect(
      const ClientVersion(version: '1.20.0', platform: 'web').storeUrl,
      isNull,
    );
    expect(
      const ClientVersion(version: '1.20.0', platform: 'ios').storeUrl,
      isNull,
    );
  });
}
