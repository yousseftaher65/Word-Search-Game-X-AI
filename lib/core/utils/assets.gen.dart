// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// Directory path: assets/images/backgrounds
  $AssetsImagesBackgroundsGen get backgrounds =>
      const $AssetsImagesBackgroundsGen();

  /// Directory path: assets/images/icons
  $AssetsImagesIconsGen get icons => const $AssetsImagesIconsGen();
}

class $AssetsImagesBackgroundsGen {
  const $AssetsImagesBackgroundsGen();

  /// File path: assets/images/backgrounds/ai_generation_loading.png
  AssetGenImage get aiGenerationLoading => const AssetGenImage(
    'assets/images/backgrounds/ai_generation_loading.png',
  );

  /// File path: assets/images/backgrounds/home_topic_entry.png
  AssetGenImage get homeTopicEntry =>
      const AssetGenImage('assets/images/backgrounds/home_topic_entry.png');

  /// File path: assets/images/backgrounds/main_game.png
  AssetGenImage get mainGame =>
      const AssetGenImage('assets/images/backgrounds/main_game.png');

  /// File path: assets/images/backgrounds/victory_results.png
  AssetGenImage get victoryResults =>
      const AssetGenImage('assets/images/backgrounds/victory_results.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    aiGenerationLoading,
    homeTopicEntry,
    mainGame,
    victoryResults,
  ];
}

class $AssetsImagesIconsGen {
  const $AssetsImagesIconsGen();

  /// File path: assets/images/icons/auto_awesome.svg
  SvgGenImage get autoAwesome =>
      const SvgGenImage('assets/images/icons/auto_awesome.svg');

  /// File path: assets/images/icons/clues_active_ic.svg
  SvgGenImage get cluesActiveIc =>
      const SvgGenImage('assets/images/icons/clues_active_ic.svg');

  /// File path: assets/images/icons/dictionary.svg
  SvgGenImage get dictionary =>
      const SvgGenImage('assets/images/icons/dictionary.svg');

  /// File path: assets/images/icons/grid_view.svg
  SvgGenImage get gridView =>
      const SvgGenImage('assets/images/icons/grid_view.svg');

  /// File path: assets/images/icons/library_active_ic.svg
  SvgGenImage get libraryActiveIc =>
      const SvgGenImage('assets/images/icons/library_active_ic.svg');

  /// File path: assets/images/icons/neural_path.svg
  SvgGenImage get neuralPath =>
      const SvgGenImage('assets/images/icons/neural_path.svg');

  /// File path: assets/images/icons/play.svg
  SvgGenImage get play => const SvgGenImage('assets/images/icons/play.svg');

  /// File path: assets/images/icons/play_active_ic.svg
  SvgGenImage get playActiveIc =>
      const SvgGenImage('assets/images/icons/play_active_ic.svg');

  /// File path: assets/images/icons/rocket.svg
  SvgGenImage get rocket => const SvgGenImage('assets/images/icons/rocket.svg');

  /// File path: assets/images/icons/share.svg
  SvgGenImage get share => const SvgGenImage('assets/images/icons/share.svg');

  /// File path: assets/images/icons/star.svg
  SvgGenImage get star => const SvgGenImage('assets/images/icons/star.svg');

  /// File path: assets/images/icons/stats_active_ic.svg
  SvgGenImage get statsActiveIc =>
      const SvgGenImage('assets/images/icons/stats_active_ic.svg');

  /// File path: assets/images/icons/target.svg
  SvgGenImage get target => const SvgGenImage('assets/images/icons/target.svg');

  /// File path: assets/images/icons/timer.svg
  SvgGenImage get timer => const SvgGenImage('assets/images/icons/timer.svg');

  /// File path: assets/images/icons/topic.svg
  SvgGenImage get topic => const SvgGenImage('assets/images/icons/topic.svg');

  /// List of all assets
  List<SvgGenImage> get values => [
    autoAwesome,
    cluesActiveIc,
    dictionary,
    gridView,
    libraryActiveIc,
    neuralPath,
    play,
    playActiveIc,
    rocket,
    share,
    star,
    statsActiveIc,
    target,
    timer,
    topic,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsImagesGen images = $AssetsImagesGen();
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

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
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

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}})
    : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
      );
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter:
          colorFilter ??
          (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
