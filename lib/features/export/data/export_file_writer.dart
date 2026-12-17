import 'dart:convert';
import 'dart:typed_data';

import 'package:birdbreeder/features/export/domain/export_format.dart';
import 'package:birdbreeder/services/platform/app_platform.dart';
import 'package:birdbreeder/services/platform/files/shareable_file.dart';
import 'package:share_plus/share_plus.dart';

/// Turns export payloads into a shareable file and hands it to the platform
/// share sheet.
///
/// Exports are throwaway artefacts — the user picks the destination (mail,
/// cloud, printer) in the share sheet — so they never land in the app's
/// documents folder, which is what the backup walks.
class ExportFileWriter {
  const ExportFileWriter._();

  /// Writes [content] as UTF-8 and returns the created file.
  static Future<XFile> writeText({
    required String content,
    required String fileName,
    required ExportFormat format,
  }) =>
      writeBytes(
        bytes: Uint8List.fromList(utf8.encode(content)),
        fileName: fileName,
        format: format,
      );

  /// [fileName] is the stem without extension, already sanitized by
  /// `ExportFileName`; only the extension is appended here.
  static Future<XFile> writeBytes({
    required Uint8List bytes,
    required String fileName,
    required ExportFormat format,
  }) =>
      createShareableFile(
        bytes,
        name: '$fileName.${format.fileExtension}',
        mimeType: format.mimeType,
      );

  /// Opens the platform share sheet for an already written export.
  ///
  /// The browser downloads the file instead: a share sheet there is missing
  /// on most computers, and where it exists it needs a fresh tap, which an
  /// export that took a moment to build no longer counts as.
  static Future<ShareResult> share(XFile file) async {
    if (AppPlatform.isWeb) {
      await file.saveTo(file.name);
      return const ShareResult('', ShareResultStatus.success);
    }
    return SharePlus.instance.share(ShareParams(files: [file]));
  }

  /// Whether [result] means the export actually left the app.
  ///
  /// Backing out of the share sheet is a deliberate choice, so reporting
  /// success afterwards would be a lie. Many Android targets cannot report
  /// what the user picked and answer `unavailable`; that counts as shared,
  /// because the alternative is staying silent on every successful share.
  static bool wasShared(ShareResult result) =>
      result.status != ShareResultStatus.dismissed;
}
