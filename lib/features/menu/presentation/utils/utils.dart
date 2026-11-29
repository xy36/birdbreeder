import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/core/extensions/screen_size_extensions.dart';

/// Whether the shell uses the phone layout: a bottom navigation bar instead
/// of a side rail.
bool useCompactNavigation(BuildContext context) => context.isMobile;
