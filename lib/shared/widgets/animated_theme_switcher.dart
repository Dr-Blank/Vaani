// Adapted from animated_theme_switcher 2.0.10, ported to package:material_ui.
// https://github.com/kherel/animated_theme_switcher
//
// MIT License
//
// Copyright (c) 2020 Kherel
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in all
// copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
// SOFTWARE.

import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

abstract class ThemeSwitcherClipper {
  const ThemeSwitcherClipper();

  Path getClip(Size size, Offset offset, double sizeRate);

  bool shouldReclip(
    CustomClipper<Path> oldClipper,
    Offset offset,
    double sizeRate,
  );
}

class ThemeSwitcherCircleClipper extends ThemeSwitcherClipper {
  const ThemeSwitcherCircleClipper();

  @override
  Path getClip(Size size, Offset offset, double sizeRate) {
    return Path()..addOval(
      Rect.fromCircle(
        center: offset,
        radius: ui.lerpDouble(0, _calcMaxRadius(size, offset), sizeRate)!,
      ),
    );
  }

  @override
  bool shouldReclip(
    CustomClipper<Path> oldClipper,
    Offset offset,
    double sizeRate,
  ) {
    return true;
  }

  static double _calcMaxRadius(Size size, Offset center) {
    final w = max(center.dx, size.width - center.dx);
    final h = max(center.dy, size.height - center.dy);
    return sqrt(w * w + h * h);
  }
}

class _ThemeSwitcherClipperBridge extends CustomClipper<Path> {
  _ThemeSwitcherClipperBridge({
    required this.sizeRate,
    required this.offset,
    required this.clipper,
  });

  final double sizeRate;
  final Offset offset;
  final ThemeSwitcherClipper clipper;

  @override
  Path getClip(Size size) {
    return clipper.getClip(size, offset, sizeRate);
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return clipper.shouldReclip(oldClipper, offset, sizeRate);
  }
}

typedef ThemeBuilder = Widget Function(BuildContext context, ThemeData theme);

class ThemeProvider extends StatefulWidget {
  const ThemeProvider({
    super.key,
    this.builder,
    this.child,
    required this.initTheme,
    this.duration = const Duration(milliseconds: 300),
  }) : assert(child != null || builder != null);

  final ThemeBuilder? builder;
  final Widget? child;
  final ThemeData initTheme;
  final Duration duration;

  @override
  State<ThemeProvider> createState() => _ThemeProviderState();
}

class _ThemeProviderState extends State<ThemeProvider>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final _ThemeModel _model;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: widget.duration, vsync: this);
    _model = _ThemeModel(startTheme: widget.initTheme, controller: _controller);
  }

  @override
  void didUpdateWidget(covariant ThemeProvider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
  }

  @override
  void dispose() {
    _model.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _ThemeModelInheritedNotifier(
      notifier: _model,
      child: Builder(
        builder: (context) {
          final model = _ThemeModelInheritedNotifier.of(context);
          return RepaintBoundary(
            key: model.previewContainer,
            child: widget.child ?? widget.builder!(context, model.theme),
          );
        },
      ),
    );
  }
}

class _ThemeModelInheritedNotifier extends InheritedNotifier<_ThemeModel> {
  const _ThemeModelInheritedNotifier({
    required _ThemeModel notifier,
    required super.child,
  }) : super(notifier: notifier);

  static _ThemeModel of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_ThemeModelInheritedNotifier>()!
        .notifier!;
  }
}

class _ThemeModel extends ChangeNotifier {
  _ThemeModel({required ThemeData startTheme, required this.controller})
    : _theme = startTheme;

  final AnimationController controller;
  final GlobalKey previewContainer = GlobalKey();

  ThemeData _theme;
  ThemeData get theme => _theme;
  ThemeData? oldTheme;
  ui.Image? image;

  ThemeSwitcherClipper clipper = const ThemeSwitcherCircleClipper();
  bool isReversed = false;
  late Offset switcherOffset;
  bool _disposed = false;

  Future<void> changeTheme({
    required ThemeData theme,
    required GlobalKey key,
    ThemeSwitcherClipper? clipper,
    required bool isReversed,
    Offset? offset,
    VoidCallback? onAnimationFinish,
  }) async {
    if (_disposed || controller.isAnimating || _theme == theme) {
      return;
    }

    final switcherOffset = _getSwitcherCoordinates(key, offset);
    if (switcherOffset == null) {
      return;
    }

    if (clipper != null) {
      this.clipper = clipper;
    }
    this.isReversed = isReversed;
    this.switcherOffset = switcherOffset;

    oldTheme = _theme;
    _theme = theme;

    final captured = await _saveScreenshot();
    if (_disposed) {
      return;
    }
    if (!captured) {
      notifyListeners();
      onAnimationFinish?.call();
      return;
    }

    if (isReversed) {
      await controller
          .reverse(from: 1.0)
          .then((_) => onAnimationFinish?.call());
    } else {
      await controller
          .forward(from: 0.0)
          .then((_) => onAnimationFinish?.call());
    }
    if (!_disposed) {
      notifyListeners();
    }
  }

  Future<bool> _saveScreenshot() async {
    final previewContext = previewContainer.currentContext;
    if (previewContext == null || !previewContext.mounted) {
      return false;
    }
    final renderObject = previewContext.findRenderObject();
    if (renderObject is! RenderRepaintBoundary) {
      return false;
    }
    if (renderObject.debugNeedsPaint) {
      await WidgetsBinding.instance.endOfFrame;
      if (_disposed || !previewContext.mounted) {
        return false;
      }
    }
    if (renderObject.debugNeedsPaint) {
      return false;
    }
    final pixelRatio = View.of(previewContext).devicePixelRatio;
    final nextImage = await renderObject.toImage(pixelRatio: pixelRatio);
    if (_disposed) {
      nextImage.dispose();
      return false;
    }
    image?.dispose();
    image = nextImage;
    notifyListeners();
    return true;
  }

  Offset? _getSwitcherCoordinates(GlobalKey switcherGlobalKey, [Offset? tap]) {
    final keyContext = switcherGlobalKey.currentContext;
    if (keyContext == null || !keyContext.mounted) {
      return null;
    }
    final renderObject = keyContext.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) {
      return null;
    }
    final size = renderObject.size;
    return renderObject
        .localToGlobal(Offset.zero)
        .translate(tap?.dx ?? (size.width / 2), tap?.dy ?? (size.height / 2));
  }

  @override
  void dispose() {
    _disposed = true;
    image?.dispose();
    image = null;
    super.dispose();
  }
}

class ThemeSwitcher extends StatefulWidget {
  const ThemeSwitcher({
    super.key,
    this.clipper = const ThemeSwitcherCircleClipper(),
    required this.builder,
  });

  final Widget Function(BuildContext context) builder;
  final ThemeSwitcherClipper clipper;

  @override
  ThemeSwitcherState createState() => ThemeSwitcherState();

  static ThemeSwitcherState of(BuildContext context) {
    final inherited = context
        .dependOnInheritedWidgetOfExactType<_InheritedThemeSwitcher>()!;
    return inherited.data;
  }
}

class ThemeSwitcherState extends State<ThemeSwitcher> {
  final GlobalKey _globalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return _InheritedThemeSwitcher(
      data: this,
      child: Builder(key: _globalKey, builder: widget.builder),
    );
  }

  void changeTheme({
    required ThemeData theme,
    bool isReversed = false,
    Offset? offset,
    VoidCallback? onAnimationFinish,
  }) {
    if (!mounted) {
      return;
    }
    // Hero flight shuttles render in the overlay, outside any ThemeProvider.
    final model = context
        .getInheritedWidgetOfExactType<_ThemeModelInheritedNotifier>()
        ?.notifier;
    if (model == null) {
      return;
    }
    model.changeTheme(
      theme: theme,
      key: _globalKey,
      clipper: widget.clipper,
      isReversed: isReversed,
      offset: offset,
      onAnimationFinish: onAnimationFinish,
    );
  }
}

class _InheritedThemeSwitcher extends InheritedWidget {
  const _InheritedThemeSwitcher({required this.data, required super.child});

  final ThemeSwitcherState data;

  @override
  bool updateShouldNotify(_InheritedThemeSwitcher oldWidget) => true;
}

class ThemeSwitchingArea extends StatelessWidget {
  const ThemeSwitchingArea({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final model = _ThemeModelInheritedNotifier.of(context);
    final Widget content;
    if (model.oldTheme == null ||
        model.oldTheme == model.theme ||
        !model.controller.isAnimating ||
        model.image == null) {
      content = _getPage(model.theme);
    } else {
      final Widget firstWidget;
      final Widget animWidget;
      if (model.isReversed) {
        firstWidget = _getPage(model.theme);
        animWidget = RawImage(image: model.image);
      } else {
        firstWidget = RawImage(image: model.image);
        animWidget = _getPage(model.theme);
      }
      content = Stack(
        children: [
          Container(
            key: const ValueKey('ThemeSwitchingAreaFirstChild'),
            child: firstWidget,
          ),
          AnimatedBuilder(
            key: const ValueKey('ThemeSwitchingAreaSecondChild'),
            animation: model.controller,
            child: animWidget,
            builder: (_, child) {
              return ClipPath(
                clipper: _ThemeSwitcherClipperBridge(
                  clipper: model.clipper,
                  offset: model.switcherOffset,
                  sizeRate: model.controller.value,
                ),
                child: child,
              );
            },
          ),
        ],
      );
    }

    return Material(child: content);
  }

  Widget _getPage(ThemeData brandTheme) {
    return Theme(
      key: const ValueKey('ThemeSwitchingAreaPage'),
      data: brandTheme,
      child: child,
    );
  }
}
