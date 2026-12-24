import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

/// Captures bird and contact photos from the camera or gallery, downscaled to keep blobs
/// (and therefore backups) small. Returns raw bytes to hand to `ImageStore`.
///
/// Both edges are capped so the long edge of portrait photos stays within
/// [maxEdge] as well (decision B-20).
class BirdImagePicker {
  BirdImagePicker._();

  static final ImagePicker _picker = ImagePicker();

  /// Longest edge in pixels a stored photo may have.
  static const double maxEdge = 1600;
  static const int _quality = 85;

  /// Takes a single photo with the camera. Null if the user cancels.
  static Future<Uint8List?> takePhoto() async {
    final file = await _picker.pickImage(
      source: ImageSource.camera,
      maxWidth: maxEdge,
      maxHeight: maxEdge,
      imageQuality: _quality,
    );
    return file?.readAsBytes();
  }

  /// Picks a single image from the gallery. Null if the user cancels.
  static Future<Uint8List?> pickOneFromGallery() async {
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: maxEdge,
      maxHeight: maxEdge,
      imageQuality: _quality,
    );
    return file?.readAsBytes();
  }

  /// Picks one or more images from the gallery. Empty if the user cancels.
  static Future<List<Uint8List>> pickFromGallery() async {
    final files = await _picker.pickMultiImage(
      maxWidth: maxEdge,
      maxHeight: maxEdge,
      imageQuality: _quality,
    );
    return Future.wait(files.map((f) => f.readAsBytes()));
  }
}
