// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsBrandingGen {
  const $AssetsBrandingGen();

  /// File path: assets/branding/birdbreeder_launcher_source.svg
  String get birdbreederLauncherSource =>
      'assets/branding/birdbreeder_launcher_source.svg';

  /// File path: assets/branding/birdbreeder_splash_source.svg
  String get birdbreederSplashSource =>
      'assets/branding/birdbreeder_splash_source.svg';

  /// File path: assets/branding/google_g.png
  AssetGenImage get googleG =>
      const AssetGenImage('assets/branding/google_g.png');

  /// File path: assets/branding/launcher_background.png
  AssetGenImage get launcherBackground =>
      const AssetGenImage('assets/branding/launcher_background.png');

  /// File path: assets/branding/launcher_foreground.png
  AssetGenImage get launcherForeground =>
      const AssetGenImage('assets/branding/launcher_foreground.png');

  /// File path: assets/branding/launcher_icon_1024.png
  AssetGenImage get launcherIcon1024 =>
      const AssetGenImage('assets/branding/launcher_icon_1024.png');

  /// File path: assets/branding/launcher_monochrome.png
  AssetGenImage get launcherMonochrome =>
      const AssetGenImage('assets/branding/launcher_monochrome.png');

  /// File path: assets/branding/splash_logo_1024.png
  AssetGenImage get splashLogo1024 =>
      const AssetGenImage('assets/branding/splash_logo_1024.png');

  /// List of all assets
  List<dynamic> get values => [
        birdbreederLauncherSource,
        birdbreederSplashSource,
        googleG,
        launcherBackground,
        launcherForeground,
        launcherIcon1024,
        launcherMonochrome,
        splashLogo1024
      ];
}

class $AssetsFontsGen {
  const $AssetsFontsGen();

  /// File path: assets/fonts/Roboto-Bold.ttf
  String get robotoBold => 'assets/fonts/Roboto-Bold.ttf';

  /// File path: assets/fonts/Roboto-Regular.ttf
  String get robotoRegular => 'assets/fonts/Roboto-Regular.ttf';

  /// File path: assets/fonts/Roboto_LICENSE.txt
  String get robotoLICENSE => 'assets/fonts/Roboto_LICENSE.txt';

  /// Directory path: assets/fonts/google
  $AssetsFontsGoogleGen get google => const $AssetsFontsGoogleGen();

  /// List of all assets
  List<String> get values => [robotoBold, robotoRegular, robotoLICENSE];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/login_image.jpg
  AssetGenImage get loginImage =>
      const AssetGenImage('assets/images/login_image.jpg');

  /// List of all assets
  List<AssetGenImage> get values => [loginImage];
}

class $AssetsThemesGen {
  const $AssetsThemesGen();

  /// File path: assets/themes/appainter_theme_blue.json
  String get appainterThemeBlue => 'assets/themes/appainter_theme_blue.json';

  /// File path: assets/themes/appainter_theme_green.json
  String get appainterThemeGreen => 'assets/themes/appainter_theme_green.json';

  /// File path: assets/themes/appainter_theme_red.json
  String get appainterThemeRed => 'assets/themes/appainter_theme_red.json';

  /// List of all assets
  List<String> get values =>
      [appainterThemeBlue, appainterThemeGreen, appainterThemeRed];
}

class $AssetsFontsGoogleGen {
  const $AssetsFontsGoogleGen();

  /// File path: assets/fonts/google/Fraunces-SemiBold.ttf
  String get frauncesSemiBold => 'assets/fonts/google/Fraunces-SemiBold.ttf';

  /// File path: assets/fonts/google/Fraunces_OFL.txt
  String get frauncesOFL => 'assets/fonts/google/Fraunces_OFL.txt';

  /// File path: assets/fonts/google/Inter-Medium.ttf
  String get interMedium => 'assets/fonts/google/Inter-Medium.ttf';

  /// File path: assets/fonts/google/Inter-Regular.ttf
  String get interRegular => 'assets/fonts/google/Inter-Regular.ttf';

  /// File path: assets/fonts/google/Inter_OFL.txt
  String get interOFL => 'assets/fonts/google/Inter_OFL.txt';

  /// File path: assets/fonts/google/NotoSansSymbols-Regular.ttf
  String get notoSansSymbolsRegular =>
      'assets/fonts/google/NotoSansSymbols-Regular.ttf';

  /// File path: assets/fonts/google/NotoSansSymbols2-Regular.ttf
  String get notoSansSymbols2Regular =>
      'assets/fonts/google/NotoSansSymbols2-Regular.ttf';

  /// File path: assets/fonts/google/NotoSansSymbols2_OFL.txt
  String get notoSansSymbols2OFL =>
      'assets/fonts/google/NotoSansSymbols2_OFL.txt';

  /// File path: assets/fonts/google/NotoSansSymbols_OFL.txt
  String get notoSansSymbolsOFL =>
      'assets/fonts/google/NotoSansSymbols_OFL.txt';

  /// List of all assets
  List<String> get values => [
        frauncesSemiBold,
        frauncesOFL,
        interMedium,
        interRegular,
        interOFL,
        notoSansSymbolsRegular,
        notoSansSymbols2Regular,
        notoSansSymbols2OFL,
        notoSansSymbolsOFL
      ];
}

class Assets {
  const Assets._();

  static const $AssetsBrandingGen branding = $AssetsBrandingGen();
  static const $AssetsFontsGen fonts = $AssetsFontsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsThemesGen themes = $AssetsThemesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}
