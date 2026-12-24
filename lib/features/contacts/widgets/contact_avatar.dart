import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/models/contact/entity/contact.dart';
import 'package:birdbreeder/shared/widgets/hash_image.dart';

/// A contact's photo, or the initials while there is none.
class ContactAvatar extends StatelessWidget {
  /// Shows [contact] in a square of [size].
  const ContactAvatar({
    required this.contact,
    required this.size,
    this.radius,
    this.color,
    this.onColor,
    super.key,
  });

  /// The contact; null shows a dash.
  final Contact? contact;

  /// Edge length in logical pixels.
  final double size;

  /// Corner radius; about a quarter of [size] by default.
  final double? radius;

  /// The background of the initials.
  final Color? color;

  /// The colour of the initials.
  final Color? onColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hash = contact?.photoHash;
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius ?? size * 0.27),
      child: SizedBox.square(
        dimension: size,
        child: hash != null
            ? HashImage(hash: hash, thumbnail: true)
            : ColoredBox(
                color: color ?? scheme.primaryContainer,
                child: Center(
                  child: Text(
                    initialsOf(contact),
                    textScaler: TextScaler.noScaling,
                    style: TextStyle(
                      fontSize: size * 0.34,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                      color: onColor ?? scheme.onPrimaryContainer,
                    ),
                  ),
                ),
              ),
      ),
    );
  }

  /// The first letters of the first and last name, or a dash without either.
  static String initialsOf(Contact? contact) {
    final initials = [contact?.firstName, contact?.lastName]
        .map((name) => name?.trim() ?? '')
        .where((name) => name.isNotEmpty)
        .map((name) => name.characters.first)
        .join();
    return initials.isEmpty ? '–' : initials.toUpperCase();
  }
}
