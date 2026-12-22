import 'package:birdbreeder/models/routing/menu_pages.dart';
import 'package:birdbreeder/shared/icons.dart';
import 'package:birdbreeder/shared/widgets/duotone_icon.dart';
import 'package:flutter/material.dart';

/// The duotone glyph of a selected destination, or its plain icon.
class SelectedDestinationIcon extends StatelessWidget {
  /// Creates the icon of [page].
  const SelectedDestinationIcon(this.page, {super.key});

  /// The selected page.
  final MenuPage page;

  @override
  Widget build(BuildContext context) => switch (page.selectedIcon) {
        final DuotoneIconData icon => DuotoneIcon(icon),
        null => Icon(page.icon),
      };
}
