import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

/// Animated technology illustration: a product (web + mobile) at the centre
/// with technologies slowly orbiting it. Decorative, so hidden from
/// assistive tech and frozen when the OS asks for reduced motion.
class TechOrbit extends StatefulWidget {
  const TechOrbit({super.key});

  static const double designSize = 540;

  @override
  State<TechOrbit> createState() => _TechOrbitState();
}

class _OrbitNode {
  const _OrbitNode(this.icon, this.label, this.radius, this.angle, this.dir);

  final IconData icon;
  final String label;
  final double radius;
  final double angle;
  final double dir;
}

class _TechOrbitState extends State<TechOrbit>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _reduced = false;

  static const _nodes = <_OrbitNode>[
    _OrbitNode(Icons.flutter_dash_rounded, 'Flutter', 158, -1.3, 1),
    _OrbitNode(Icons.language_rounded, 'Web', 158, 0.8, 1),
    _OrbitNode(Icons.storage_rounded, 'Database', 158, 2.9, 1),
    _OrbitNode(Icons.api_rounded, 'API', 238, -2.4, -1),
    _OrbitNode(Icons.cloud_outlined, 'Cloud', 238, -0.2, -1),
    _OrbitNode(Icons.shopping_bag_outlined, 'E-commerce', 238, 1.9, -1),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 70),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduced = MediaQuery.disableAnimationsOf(context);
    if (_reduced) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const size = TechOrbit.designSize;
    const center = Offset(size / 2, size / 2);

    return ExcludeSemantics(
      child: RepaintBoundary(
        child: AspectRatio(
          aspectRatio: 1,
          child: FittedBox(
            fit: BoxFit.contain,
            child: SizedBox(
              width: size,
              height: size,
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final t = _controller.value * 2 * math.pi;
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: CustomPaint(painter: _RingsPainter(t)),
                      ),
                      for (final n in _nodes)
                        Positioned(
                          left:
                              center.dx +
                              n.radius * math.cos(n.angle + n.dir * t),
                          top:
                              center.dy +
                              n.radius * math.sin(n.angle + n.dir * t),
                          child: FractionalTranslation(
                            translation: const Offset(-0.5, -0.5),
                            child: _NodeChip(node: n),
                          ),
                        ),
                      Positioned(
                        left: center.dx - 150,
                        top: center.dy - 100 + math.sin(t * 6) * 4,
                        child: const _CoreCard(),
                      ),
                      Positioned(
                        left: center.dx + 62,
                        top: center.dy - 4 + math.cos(t * 6) * 5,
                        child: const _PhoneCard(),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NodeChip extends StatelessWidget {
  const _NodeChip({required this.node});

  final _OrbitNode node;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 14, 8),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: AppColors.yellow.withValues(alpha: 0.35)),
        boxShadow: [
          BoxShadow(
            color: AppColors.yellow.withValues(alpha: 0.12),
            blurRadius: 18,
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(node.icon, size: 18, color: AppColors.yellow),
          const SizedBox(width: 8),
          Text(
            node.label,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.alabaster,
            ),
          ),
        ],
      ),
    );
  }
}

class _CoreCard extends StatelessWidget {
  const _CoreCard();

  @override
  Widget build(BuildContext context) {
    Widget line(double w, [Color? c]) => Container(
      width: w,
      height: 6,
      margin: const EdgeInsets.only(bottom: 9),
      decoration: BoxDecoration(
        color: c ?? AppColors.alabaster.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(4),
      ),
    );

    return Container(
      width: 230,
      height: 170,
      decoration: BoxDecoration(
        color: AppColors.charcoal,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.alabaster.withValues(alpha: 0.18)),
        boxShadow: [
          BoxShadow(
            color: AppColors.yellow.withValues(alpha: 0.14),
            blurRadius: 50,
            offset: const Offset(0, 24),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 28,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.obsidian,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              border: Border(
                bottom: BorderSide(
                  color: AppColors.alabaster.withValues(alpha: 0.08),
                ),
              ),
            ),
            child: Row(
              children: [
                for (final c in const [
                  Color(0xFF6A6A6A),
                  Color(0xFF8A8A8A),
                  AppColors.yellow,
                ]) ...[
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 6),
                ],
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  line(60, AppColors.yellow),
                  line(140),
                  line(110),
                  line(90, AppColors.gold.withValues(alpha: 0.6)),
                  line(125),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PhoneCard extends StatelessWidget {
  const _PhoneCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 104,
      height: 190,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.obsidian,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.alabaster.withValues(alpha: 0.28),
          width: 1.6,
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black, blurRadius: 30, offset: Offset(0, 14)),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.yellow.withValues(alpha: 0.9),
              AppColors.goldDeep,
            ],
          ),
        ),
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 22,
              height: 22,
              decoration: const BoxDecoration(
                color: AppColors.obsidian,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.bolt_rounded,
                size: 14,
                color: AppColors.yellow,
              ),
            ),
            const Spacer(),
            for (final w in const [60.0, 44.0])
              Container(
                width: w,
                height: 6,
                margin: const EdgeInsets.only(bottom: 6),
                decoration: BoxDecoration(
                  color: AppColors.obsidian.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            const SizedBox(height: 4),
            Container(
              height: 22,
              decoration: BoxDecoration(
                color: AppColors.obsidian,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RingsPainter extends CustomPainter {
  _RingsPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);

    canvas.drawCircle(
      c,
      size.width * 0.5,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppColors.yellow.withValues(alpha: 0.16),
            Colors.transparent,
          ],
        ).createShader(Rect.fromCircle(center: c, radius: size.width * 0.5)),
    );

    for (final (radius, dir, alpha) in const [
      (158.0, 1.0, 0.26),
      (238.0, -1.0, 0.18),
    ]) {
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = AppColors.yellow.withValues(alpha: alpha);
      const segments = 72;
      const sweep = 2 * math.pi / segments;
      for (var i = 0; i < segments; i++) {
        canvas.drawArc(
          Rect.fromCircle(center: c, radius: radius),
          i * sweep + dir * t * 0.5,
          sweep * 0.55,
          false,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _RingsPainter old) => old.t != t;
}
