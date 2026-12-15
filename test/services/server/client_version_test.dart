import 'package:birdbreeder/services/server/client_version.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('sends version and platform as headers', () {
    const version = ClientVersion(version: '1.20.0', platform: 'android');

    expect(version.headers, {
      'x-birdbreeder-version': '1.20.0',
      'x-birdbreeder-platform': 'android',
    });
  });

  test('sends no headers from the browser', () {
    const version = ClientVersion(version: '1.20.0', platform: 'web');

    expect(version.headers, isEmpty);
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
