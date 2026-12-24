import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/utils.dart';

/// Where a new photo comes from.
enum PhotoSource {
  /// Taken now.
  camera,

  /// Already on the device.
  gallery,
}

/// Asks where to take a photo from; null if the user cancels.
Future<PhotoSource?> choosePhotoSource(BuildContext context) =>
    openSheet<PhotoSource>(
      context,
      const _PhotoSources(),
      desktopWidth: 360,
    );

class _PhotoSources extends StatelessWidget {
  const _PhotoSources();

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.bird.sections.photos;
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(AppIcons.camera),
            title: Text(tr.source_camera),
            onTap: () => Navigator.of(context).pop(PhotoSource.camera),
          ),
          ListTile(
            leading: const Icon(AppIcons.gallery),
            title: Text(tr.source_gallery),
            onTap: () => Navigator.of(context).pop(PhotoSource.gallery),
          ),
        ],
      ),
    );
  }
}
