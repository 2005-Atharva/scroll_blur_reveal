import 'package:flutter/material.dart';
import 'package:flutter_shaders/flutter_shaders.dart';
import 'dart:ui' as ui;

/// Blurs the bottom edge of [child]. The blur grows smoothly from zero.
class BottomBlur extends StatelessWidget {
  const BottomBlur({
    super.key,
    required this.child,
    this.height = 80,
    this.sigma = 8,
    this.fade = 0.7,
    this.fadeColor = Colors.white,
    this.enabled = true,
  });

  final Widget child;
  final double height;
  final double sigma;

  /// How much black, grey and white areas fade at the very bottom (0 to 1).
  final double fade;

  /// Usually your page background color.
  final Color fadeColor;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return _pass(const Offset(0, 1), fade, _pass(const Offset(1, 0), 0, child));
  }

  Widget _pass(Offset direction, double fade, Widget content) {
    return _FallbackShaderBuilder(
      child: content,
      builder: (context, shader, child) => shader == null
          ? child!
          : AnimatedSampler(
              enabled: enabled,
              (image, size, canvas) {
                shader
                  ..setFloat(0, size.width)
                  ..setFloat(1, size.height)
                  ..setFloat(2, direction.dx)
                  ..setFloat(3, direction.dy)
                  ..setFloat(4, sigma)
                  ..setFloat(5, height)
                  ..setFloat(6, fade)
                  ..setFloat(7, fadeColor.r)
                  ..setFloat(8, fadeColor.g)
                  ..setFloat(9, fadeColor.b)
                  ..setImageSampler(0, image);
                canvas.drawRect(Offset.zero & size, Paint()..shader = shader);
              },
              child: child!,
            ),
    );
  }
}

class _FallbackShaderBuilder extends StatefulWidget {
  const _FallbackShaderBuilder({
    required this.child,
    required this.builder,
  });

  final Widget child;
  final Widget Function(
    BuildContext,
    ui.FragmentShader?,
    Widget?,
  ) builder;

  @override
  State<_FallbackShaderBuilder> createState() => _FallbackShaderBuilderState();
}

class _FallbackShaderBuilderState extends State<_FallbackShaderBuilder> {
  ui.FragmentShader? _shader;
  static ui.FragmentProgram? _cachedProgram;

  @override
  void initState() {
    super.initState();
    _loadShader();
  }

  Future<void> _loadShader() async {
    final cachedProgram = _cachedProgram;
    if (cachedProgram != null) {
      if (!mounted) return;
      setState(() => _shader = cachedProgram.fragmentShader());
      return;
    }

    for (final key in const [
      'packages/scroll_blur_reveal/shaders/progressive_blur.frag',
      'shaders/progressive_blur.frag',
    ]) {
      try {
        final program = await ui.FragmentProgram.fromAsset(key);
        if (!mounted) return;
        _cachedProgram = program;
        setState(() => _shader = program.fragmentShader());
        return;
      } catch (_) {
        // Try the app-level asset key used when this package is the app itself.
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, _shader, widget.child);
  }
}

extension BottomBlurExtension on Widget {
  Widget bottomBlur({
    double height = 80,
    double sigma = 8,
    double fade = 0.7,
    Color fadeColor = Colors.white,
    bool enabled = true,
  }) =>
      BottomBlur(
        height: height,
        sigma: sigma,
        fade: fade,
        fadeColor: fadeColor,
        enabled: enabled,
        child: this,
      );
}
