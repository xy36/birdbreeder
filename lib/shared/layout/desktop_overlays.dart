import 'package:birdbreeder/shared/layout/breakpoints.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

/// Whether choices, menus and forms open next to the pointer or as a dialog
/// instead of as a sheet at the bottom edge.
///
/// Phones and tablets keep sheets, also in the browser: a sheet is close to
/// the thumb. So does a narrow window on a computer.
bool usesDesktopOverlays(BuildContext context) =>
    MediaQuery.sizeOf(context).width >= Breakpoints.expanded &&
    switch (defaultTargetPlatform) {
      TargetPlatform.android ||
      TargetPlatform.iOS ||
      TargetPlatform.fuchsia =>
        false,
      TargetPlatform.linux ||
      TargetPlatform.macOS ||
      TargetPlatform.windows =>
        true,
    };
