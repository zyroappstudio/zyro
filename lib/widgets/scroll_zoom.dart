import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'viewport_progress.dart';

/// Scales a child based on how close its center is to the viewport center.
class ScrollZoom extends SingleChildRenderObjectWidget {
  const ScrollZoom({
    super.key,
    required this.scrollable,
    this.minScale = 0.94,
    this.maxScale = 1.04,
    super.child,
  });

  final ScrollableState? scrollable;
  final double minScale;
  final double maxScale;

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderScrollZoom(
      scrollable: scrollable,
      minScale: minScale,
      maxScale: maxScale,
    );
  }

  @override
  void updateRenderObject(BuildContext context, RenderScrollZoom renderObject) {
    renderObject
      ..scrollable = scrollable
      ..minScale = minScale
      ..maxScale = maxScale;
  }
}

class RenderScrollZoom extends RenderProxyBox {
  RenderScrollZoom({
    required ScrollableState? scrollable,
    required double minScale,
    required double maxScale,
  }) : _scrollable = scrollable,
       _minScale = minScale,
       _maxScale = maxScale;

  ScrollableState? _scrollable;
  double _minScale;
  double _maxScale;
  double _scale = 1;

  set scrollable(ScrollableState? value) {
    if (_scrollable == value) return;
    _scrollable?.position.removeListener(_onScroll);
    _scrollable = value;
    _scrollable?.position.addListener(_onScroll);
    markNeedsPaint();
  }

  set minScale(double value) {
    if (_minScale == value) return;
    _minScale = value;
    markNeedsPaint();
  }

  set maxScale(double value) {
    if (_maxScale == value) return;
    _maxScale = value;
    markNeedsPaint();
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _scrollable?.position.addListener(_onScroll);
  }

  @override
  void detach() {
    _scrollable?.position.removeListener(_onScroll);
    super.detach();
  }

  void _onScroll() {
    markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (child == null || size.isEmpty) return;

    final scrollable = _scrollable;
    if (scrollable == null) {
      context.paintChild(child!, offset);
      return;
    }

    final box = this;
    final topLeft = box.localToGlobal(Offset.zero);
    final centerY = topLeft.dy + size.height / 2;
    final viewHeight =
        scrollable.context.size?.height ??
        WidgetsBinding
                .instance
                .platformDispatcher
                .views
                .first
                .physicalSize
                .height /
            WidgetsBinding
                .instance
                .platformDispatcher
                .views
                .first
                .devicePixelRatio;
    final viewCenter = viewHeight / 2;
    final distance = (centerY - viewCenter).abs();
    final t = (1 - (distance / (viewHeight * 0.65))).clamp(0.0, 1.0);
    _scale =
        _minScale + (_maxScale - _minScale) * Curves.easeOutCubic.transform(t);

    final center = offset + size.center(Offset.zero);
    context.pushTransform(
      needsCompositing,
      offset,
      Matrix4.identity()
        ..translateByDouble(center.dx, center.dy, 0, 1)
        ..scaleByDouble(_scale, _scale, 1, 1)
        ..translateByDouble(-center.dx, -center.dy, 0, 1),
      (context, offset) => context.paintChild(child!, offset),
    );
  }
}

/// Scroll-scrubbed card motion: slides/fades into view (staggered left to
/// right) and then breathes between zoom-in / zoom-out around viewport centre.
class ZoomOnScroll extends StatelessWidget {
  const ZoomOnScroll({
    super.key,
    required this.child,
    this.minScale = 0.94,
    this.maxScale = 1.04,
    this.reveal = true,
  });

  final Widget child;
  final double minScale;
  final double maxScale;
  final bool reveal;

  @override
  Widget build(BuildContext context) {
    final scrollable = Scrollable.maybeOf(context);
    final zoom = ScrollZoom(
      scrollable: scrollable,
      minScale: minScale,
      maxScale: maxScale,
      child: child,
    );
    if (!reveal) return zoom;
    return Reveal(autoStagger: true, child: zoom);
  }
}
