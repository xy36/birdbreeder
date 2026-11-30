import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/theme/app_colors.dart';

export 'package:birdbreeder/core/extensions/sex_extensions.dart';

enum Sex {
  male,
  female,
  unknown;

  IconData get iconData => switch (this) {
        Sex.male => AppIcons.sexMale,
        Sex.female => AppIcons.sexFemale,
        Sex.unknown => AppIcons.sexUnknown,
      };

  /// Unicode glyph used in compact UI badges.
  ///
  /// The trailing variation selector U+FE0E asks for the plain text glyph:
  /// without it Android draws ♂ and ♀ as color emoji in fixed cyan and
  /// magenta, ignoring the text color and the theme.
  String get symbol => switch (this) {
        Sex.male => '♂\u{FE0E}',
        Sex.female => '♀\u{FE0E}',
        Sex.unknown => '?',
      };

  Color colorOf(BuildContext context) {
    final c = context.appColors;
    return switch (this) {
      Sex.male => c.sexMale,
      Sex.female => c.sexFemale,
      Sex.unknown => c.sexUnknown,
    };
  }

  String getDisplayName(BuildContext context) => switch (this) {
        Sex.male => context.tr.common.sex.male,
        Sex.female => context.tr.common.sex.female,
        Sex.unknown => context.tr.common.sex.unknown,
      };

  Widget getIcon(BuildContext context, {double size = 24}) {
    return Icon(iconData, color: colorOf(context), size: size);
  }
}
