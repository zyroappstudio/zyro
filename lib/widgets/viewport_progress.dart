import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Where a widget currently sits in the scroll viewport.
class ViewportInfo {
  const ViewportInfo({
    this.pass = 0.5,
    this.enter = 1,
    this.left = 0,
    this.viewportWidth = 1,
  });

  /// 0 when the widget's top touches the viewport bottom, 1 when its bottom
  /// leaves through the viewport top.
  final double pass;

  /// 0 when the widget's top is at the viewport bottom, 1 once it has risen
  /// past ~45% of the viewport height.
  final double enter;

  final double left;
  final double viewportWidth;

  /// 0..1 left-to-right position, used to stagger siblings in a row.
  double get stagger => (left / viewportWidth).clamp(0.0, 1.0);
}

typedef ViewportWidgetBuilder =
    Widget Function(BuildContext context, ViewportInfo info, Widget? child);

/// Rebuilds [builder] on every scroll tick with the widget's viewport position,
/// so animations scrub with the scrollbar (and reverse when scrolling back).
class ViewportProgress extends StatefulWidget {
  const ViewportProgress({super.key, required this.builder, this.child});

  final ViewportWidgetBuilder builder;
  final Widget? child;

  @override
  State<ViewportProgress> createState() => _ViewportProgressState();
}

class _ViewportProgressState extends State<ViewportProgress> {
  ScrollPosition? _position;
  bool _checkScheduled = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next = Scrollable.maybeOf(context)?.position;
    if (next != _position) {
      _position?.removeListener(_onScroll);
      _position = next;
      _position?.addListener(_onScroll);
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    if (!mounted) return;
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    } else {
      setState(() {});
    }
  }

  ViewportInfo? _measure() {
    final ro = context.findRenderObject();
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) return null;
    final view = MediaQuery.sizeOf(context);
    final origin = ro.localToGlobal(Offset.zero);
    final height = ro.size.height;
    final pass = (view.height - origin.dy) / (view.height + height);
    final enter = (view.height - origin.dy) / (view.height * 0.55);
    return ViewportInfo(
      pass: pass.clamp(0.0, 1.0),
      enter: enter.clamp(0.0, 1.0),
      left: origin.dx,
      viewportWidth: view.width,
    );
  }

  static bool _differs(ViewportInfo? a, ViewportInfo? b) {
    if (a == null || b == null) return a != b;
    return (a.enter - b.enter).abs() > 0.002 ||
        (a.pass - b.pass).abs() > 0.002 ||
        (a.left - b.left).abs() > 1;
  }

  @override
  Widget build(BuildContext context) {
    // Measuring during build sees the *previous* layout, so after the frame
    // re-measure and rebuild if the position moved (e.g. a jump or fling end).
    // This converges as soon as layout is stable.
    final info = _measure();
    if (!_checkScheduled) {
      _checkScheduled = true;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _checkScheduled = false;
        if (mounted && _differs(_measure(), info)) setState(() {});
      });
    }
    return widget.builder(context, info ?? const ViewportInfo(), widget.child);
  }
}

/// Fades, lifts and scales its child into place as it scrolls into view.
/// Fully reversible: scrolling back up plays the motion backwards.
class Reveal extends StatelessWidget {
  const Reveal({
    super.key,
    required this.child,
    this.dy = 56,
    this.dx = 0,
    this.delay = 0,
    this.scaleFrom = 0.94,
    this.autoStagger = false,
  });

  final Widget child;
  final double dy;
  final double dx;
  final double delay;
  final double scaleFrom;

  /// Delay siblings further to the right slightly more.
  final bool autoStagger;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return ViewportProgress(
      child: child,
      builder: (context, info, child) {
        final d = (delay + (autoStagger ? info.stagger * 0.3 : 0)).clamp(
          0.0,
          0.8,
        );
        final raw = ((info.enter - d) / (1 - d)).clamp(0.0, 1.0);
        final e = Curves.easeOutCubic.transform(raw);
        final scale = scaleFrom + (1 - scaleFrom) * e;
        return Opacity(
          opacity: e,
          child: Transform.translate(
            offset: Offset(dx * (1 - e), dy * (1 - e)),
            child: Transform.scale(scale: scale, child: child),
          ),
        );
      },
    );
  }
}
