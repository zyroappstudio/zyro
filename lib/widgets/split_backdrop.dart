import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// How the white / black halves are cut across the section.
enum SplitBackdropStyle {
  /// Top-left → bottom-right diagonal (＼).
  diagonalDown,

  /// Top-right → bottom-left diagonal (／).
  diagonalUp,

  /// Vertical half: left white, right black.
  vertical,

  /// Horizontal half: top white, bottom black.
  horizontal,
}

/// Full-bleed backdrop painted half paper-white and half black.
class SplitBackdrop extends StatelessWidget {
  const SplitBackdrop({
    super.key,
    required this.child,
    this.style = SplitBackdropStyle.diagonalDown,
    this.flip = false,
    this.edgeAccent = true,
  });

  final Widget child;
  final SplitBackdropStyle style;

  /// Swap which side is white vs black.
  final bool flip;

  /// Thin yellow hairline along the split.
  final bool edgeAccent;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.passthrough,
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _SplitPainter(
              style: style,
              flip: flip,
              edgeAccent: edgeAccent,
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _SplitPainter extends CustomPainter {
  const _SplitPainter({
    required this.style,
    required this.flip,
    required this.edgeAccent,
  });

  final SplitBackdropStyle style;
  final bool flip;
  final bool edgeAccent;

  @override
  void paint(Canvas canvas, Size size) {
    final white = Paint()..color = AppColors.paper;
    final black = Paint()..color = AppColors.obsidian;
    final a = flip ? black : white;
    final b = flip ? white : black;

    final pathA = Path();
    final pathB = Path();
    late Offset p0;
    late Offset p1;

    switch (style) {
      case SplitBackdropStyle.diagonalDown:
        // White: top-left triangle · Black: bottom-right.
        pathA
          ..moveTo(0, 0)
          ..lineTo(size.width, 0)
          ..lineTo(0, size.height)
          ..close();
        pathB
          ..moveTo(size.width, 0)
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();
        p0 = Offset(size.width, 0);
        p1 = Offset(0, size.height);
      case SplitBackdropStyle.diagonalUp:
        pathA
          ..moveTo(0, 0)
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();
        pathB
          ..moveTo(0, 0)
          ..lineTo(size.width, 0)
          ..lineTo(size.width, size.height)
          ..close();
        p0 = Offset(0, 0);
        p1 = Offset(size.width, size.height);
      case SplitBackdropStyle.vertical:
        final mid = size.width * 0.5;
        pathA
          ..moveTo(0, 0)
          ..lineTo(mid, 0)
          ..lineTo(mid, size.height)
          ..lineTo(0, size.height)
          ..close();
        pathB
          ..moveTo(mid, 0)
          ..lineTo(size.width, 0)
          ..lineTo(size.width, size.height)
          ..lineTo(mid, size.height)
          ..close();
        p0 = Offset(mid, 0);
        p1 = Offset(mid, size.height);
      case SplitBackdropStyle.horizontal:
        final mid = size.height * 0.5;
        pathA
          ..moveTo(0, 0)
          ..lineTo(size.width, 0)
          ..lineTo(size.width, mid)
          ..lineTo(0, mid)
          ..close();
        pathB
          ..moveTo(0, mid)
          ..lineTo(size.width, mid)
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();
        p0 = Offset(0, mid);
        p1 = Offset(size.width, mid);
    }

    canvas.drawPath(pathA, a);
    canvas.drawPath(pathB, b);

    if (edgeAccent) {
      canvas.drawLine(
        p0,
        p1,
        Paint()
          ..color = AppColors.yellow.withValues(alpha: 0.55)
          ..strokeWidth = 1.25
          ..style = PaintingStyle.stroke,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SplitPainter old) =>
      old.style != style || old.flip != flip || old.edgeAccent != edgeAccent;
}

/// Renders [builder] twice, clipped to each half of a split, with ink colors
/// that stay readable on paper and black.
class DualTone extends StatelessWidget {
  const DualTone({
    super.key,
    required this.builder,
    this.style = SplitBackdropStyle.diagonalDown,
    this.flip = false,
  });

  final Widget Function(Color ink) builder;
  final SplitBackdropStyle style;
  final bool flip;

  @override
  Widget build(BuildContext context) {
    final onPaper = flip ? AppColors.alabaster : AppColors.obsidian;
    final onBlack = flip ? AppColors.obsidian : AppColors.alabaster;
    return Stack(
      fit: StackFit.passthrough,
      children: [
        ClipPath(
          clipper: SplitHalfClipper(style: style, blackHalf: false, flip: flip),
          child: builder(onPaper),
        ),
        ClipPath(
          clipper: SplitHalfClipper(style: style, blackHalf: true, flip: flip),
          child: builder(onBlack),
        ),
      ],
    );
  }
}

/// Clips to one half of a [SplitBackdropStyle] cut. Coordinates are local
/// to the clipped child — use a full-bleed parent so they match the backdrop.
class SplitHalfClipper extends CustomClipper<Path> {
  const SplitHalfClipper({
    required this.style,
    required this.blackHalf,
    this.flip = false,
  });

  final SplitBackdropStyle style;
  final bool blackHalf;
  final bool flip;

  @override
  Path getClip(Size size) {
    // Without flip: pathA = paper, pathB = black (same as painter).
    final wantB = flip ? !blackHalf : blackHalf;
    final path = Path();
    switch (style) {
      case SplitBackdropStyle.diagonalDown:
        if (wantB) {
          path
            ..moveTo(size.width, 0)
            ..lineTo(size.width, size.height)
            ..lineTo(0, size.height)
            ..close();
        } else {
          path
            ..moveTo(0, 0)
            ..lineTo(size.width, 0)
            ..lineTo(0, size.height)
            ..close();
        }
      case SplitBackdropStyle.diagonalUp:
        if (wantB) {
          path
            ..moveTo(0, 0)
            ..lineTo(size.width, 0)
            ..lineTo(size.width, size.height)
            ..close();
        } else {
          path
            ..moveTo(0, 0)
            ..lineTo(size.width, size.height)
            ..lineTo(0, size.height)
            ..close();
        }
      case SplitBackdropStyle.vertical:
        final mid = size.width * 0.5;
        if (wantB) {
          path
            ..moveTo(mid, 0)
            ..lineTo(size.width, 0)
            ..lineTo(size.width, size.height)
            ..lineTo(mid, size.height)
            ..close();
        } else {
          path
            ..moveTo(0, 0)
            ..lineTo(mid, 0)
            ..lineTo(mid, size.height)
            ..lineTo(0, size.height)
            ..close();
        }
      case SplitBackdropStyle.horizontal:
        final mid = size.height * 0.5;
        if (wantB) {
          path
            ..moveTo(0, mid)
            ..lineTo(size.width, mid)
            ..lineTo(size.width, size.height)
            ..lineTo(0, size.height)
            ..close();
        } else {
          path
            ..moveTo(0, 0)
            ..lineTo(size.width, 0)
            ..lineTo(size.width, mid)
            ..lineTo(0, mid)
            ..close();
        }
    }
    return path;
  }

  @override
  bool shouldReclip(covariant SplitHalfClipper old) =>
      old.style != style || old.blackHalf != blackHalf || old.flip != flip;
}
