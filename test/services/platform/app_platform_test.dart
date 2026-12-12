import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  test('reports iOS', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;

    expect(AppPlatform.isIOS, isTrue);
    expect(AppPlatform.isAndroid, isFalse);
    expect(AppPlatform.isWeb, isFalse);
  });

  test('reports Android', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;

    expect(AppPlatform.isIOS, isFalse);
    expect(AppPlatform.isAndroid, isTrue);
  });

  test('reports neither on other platforms', () {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;

    expect(AppPlatform.isIOS, isFalse);
    expect(AppPlatform.isAndroid, isFalse);
  });
}
