import 'dart:async';
import 'dart:developer' as developer;
import 'dart:typed_data';

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/contacts/widgets/contact_avatar.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/services/images/bird_image_picker.dart';
import 'package:birdbreeder/services/images/image_store.dart';
import 'package:birdbreeder/services/images/thumbnails.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/photo_source.dart';

/// Lets the user add, change or remove a contact's photo.
///
/// The picked file goes into the ImageStore at once, the contact changes with
/// the rest of the form. A file whose form is discarded is reclaimed by the
/// store's clean-up.
class ContactPhotoField extends StatelessWidget {
  /// Shows the photo of [contact]; [onChanged] gets the new hash.
  const ContactPhotoField({
    required this.contact,
    required this.onChanged,
    this.pick = _pick,
    super.key,
  });

  /// The contact as the form holds it.
  final Contact contact;

  /// Called with the new photo's hash, or null after removing it.
  final ValueChanged<String?> onChanged;

  /// Reads a photo from its source; tests replace it.
  final Future<Uint8List?> Function(PhotoSource source) pick;

  static Future<Uint8List?> _pick(PhotoSource source) => switch (source) {
        PhotoSource.camera => BirdImagePicker.takePhoto(),
        PhotoSource.gallery => BirdImagePicker.pickOneFromGallery(),
      };

  Future<void> _choose(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final failed = context.tr.contacts.photo.failed;
    final source = await choosePhotoSource(context);
    if (source == null) return;
    try {
      final bytes = await pick(source);
      if (bytes == null) return;
      final hash = await ImageStore.put(bytes);
      await Thumbnails.backfill([hash]);
      if (context.mounted) onChanged(hash);
    } on Object catch (error, stackTrace) {
      developer.log(
        'Could not take over the contact photo',
        name: 'birdbreeder.contacts',
        level: 900,
        error: error,
        stackTrace: stackTrace,
      );
      messenger.showSnackBar(SnackBar(content: Text(failed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.contacts.photo;
    final hasPhoto = contact.photoHash != null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        children: [
          // The button below says the same to a screen reader.
          ExcludeSemantics(
            child: InkWell(
              borderRadius: BorderRadius.circular(26),
              onTap: () => unawaited(_choose(context)),
              child: ContactAvatar(contact: contact, size: 96),
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: () => unawaited(_choose(context)),
                icon: const Icon(AppIcons.addAPhoto),
                label: Text(hasPhoto ? tr.change : tr.add),
              ),
              if (hasPhoto)
                TextButton.icon(
                  onPressed: () => onChanged(null),
                  icon: const Icon(AppIcons.delete),
                  label: Text(tr.remove),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
