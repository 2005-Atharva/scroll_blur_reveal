import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';

/// Moves [child] up from blurry to clear when it first comes on screen.
class BlurReveal extends StatefulWidget {
  const BlurReveal({
    super.key,
    required this.child,
    this.animate = true,
    this.duration = const Duration(milliseconds: 700),
    this.delay = Duration.zero,
    this.sigma = 10,
    this.offset = 24,
    this.curve = Curves.easeOutCubic,
  });

  final Widget child;
  final bool animate;
  final Duration duration;
  final Duration delay;
  final double sigma;

  /// How far below its final place the child starts.
  final double offset;
  final Curve curve;

  @override
  State<BlurReveal> createState() => _BlurRevealState();
}

class _BlurRevealState extends State<BlurReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: widget.duration);
  ScrollPosition? _position;
  Timer? _timer;
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _position?.removeListener(_check);
    _position = Scrollable.maybeOf(context)?.position;
    if (!_started) _position?.addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void didUpdateWidget(BlurReveal oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }

    if (oldWidget.animate != widget.animate) {
      _timer?.cancel();
      _timer = null;

      if (widget.animate) {
        _started = false;
        _controller.reset();
        _position?.removeListener(_check);
        _position = Scrollable.maybeOf(context)?.position;
        _position?.addListener(_check);
        WidgetsBinding.instance.addPostFrameCallback((_) => _check());
      } else {
        _started = false;
        _controller.reset();
        _position?.removeListener(_check);
      }
    }
  }

  // Start only when the top of the widget is actually on screen.
  void _check() {
    if (!mounted || _started || !widget.animate) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return;
    if (box.localToGlobal(Offset.zero).dy >=
        MediaQuery.sizeOf(context).height) {
      return;
    }
    _started = true;
    _position?.removeListener(_check);
    _timer = Timer(widget.delay, _controller.forward);
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.animate || MediaQuery.disableAnimationsOf(context)) {
      return RepaintBoundary(child: widget.child);
    }
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final t = widget.curve.transform(_controller.value);
        final blur = widget.sigma * (1 - t);
        return RepaintBoundary(
          child: Transform.translate(
            offset: Offset(0, widget.offset * (1 - t)),
            child: Opacity(
              opacity: t.clamp(0.0, 1.0),
              child: ImageFiltered(
                enabled: blur > 0.01,
                imageFilter: ImageFilter.blur(
                  sigmaX: blur,
                  sigmaY: blur,
                  tileMode: TileMode.decal,
                ),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Text that reveals one line after another.
class BlurRevealText extends StatelessWidget {
  const BlurRevealText(
    this.text, {
    super.key,
    this.style,
    this.textAlign = TextAlign.start,
    this.animate = true,
    this.stagger = const Duration(milliseconds: 150),
    this.delay = Duration.zero,
  });

  final String text;
  final TextStyle? style;
  final TextAlign textAlign;
  final bool animate;
  final Duration stagger;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final effective = DefaultTextStyle.of(context).style.merge(style);
    if (!animate) return Text(text, style: effective, textAlign: textAlign);

    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: text, style: effective),
          textDirection: Directionality.of(context),
          textScaler: MediaQuery.textScalerOf(context),
          textAlign: textAlign,
        )..layout(maxWidth: constraints.maxWidth);

        final lines = <String>[];
        var start = 0;
        while (start < text.length) {
          final range = painter.getLineBoundary(TextPosition(offset: start));
          final end = range.end > start ? range.end : start + 1;
          lines.add(text.substring(start, end).trimRight());
          start = end;
        }
        painter.dispose();

        return Semantics(
          label: text,
          excludeSemantics: true,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: switch (textAlign) {
              TextAlign.center => CrossAxisAlignment.center,
              TextAlign.right || TextAlign.end => CrossAxisAlignment.end,
              _ => CrossAxisAlignment.start,
            },
            children: [
              for (final (i, line) in lines.indexed)
                BlurReveal(
                  delay: delay + stagger * i,
                  child: Text(line, style: effective, softWrap: false),
                ),
            ],
          ),
        );
      },
    );
  }
}

extension BlurRevealExtension on Widget {
  Widget blurReveal({bool animate = true, Duration delay = Duration.zero}) =>
      BlurReveal(animate: animate, delay: delay, child: this);
}
