import 'dart:io';
import 'dart:typed_data';

import 'package:birdbreeder/services/platform/files/shareable_file.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

/// Routes `getTemporaryDirectory` to a real temp dir for tests.
class _FakePathProvider extends PathProviderPlatform
    with MockPlatformInterfaceMixin {
  _FakePathProvider(this.root);
  final String root;

  @override
  Future<String?> getTemporaryPath() async => root;
}

void main() {
  late Directory tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('shareable_file_test');
    PathProviderPlatform.instance = _FakePathProvider(tempDir.path);
  });

  tearDown(() async {
    if (tempDir.existsSync()) await tempDir.delete(recursive: true);
  });

  test('writes the bytes under the given name into the temporary folder',
      () async {
    final bytes = Uint8List.fromList([1, 2, 3]);

    final file = await createShareableFile(
      bytes,
      name: 'stammbaum.png',
      mimeType: 'image/png',
    );

    expect(file.name, 'stammbaum.png');
    expect(file.mimeType, 'image/png');
    expect(file.path, '${tempDir.path}${Platform.pathSeparator}stammbaum.png');
    expect(await file.readAsBytes(), bytes);
  });
}
