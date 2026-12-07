import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/content.dart';
import '../theme/app_colors.dart';
import 'buttons.dart';
import 'responsive.dart';
import 'tech_orbit.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({
    super.key,
    required this.onPrimaryCta,
    required this.onSecondaryCta,
  });

  final VoidCallback onPrimaryCta;
  final VoidCallback onSecondaryCta;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entrance;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _entrance = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();
    _fade = CurvedAnimation(parent: _entrance, curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _entrance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final wide = size.width >= Responsive.tabletMax;
    final mobile = size.width < Responsive.mobileMax;
    final pad = Responsive.pagePadding(size.width);

    final text = _HeroText(
      wide: wide,
      mobile: mobile,
      onPrimary: widget.onPrimaryCta,
      onSecondary: widget.onSecondaryCta,
    );

    final illustration = ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: wide ? 600 : math.min(size.width - pad * 2, 460),
      ),
      child: const TechOrbit(),
    );

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: wide ? math.max(size.height, 720) : 0,
      ),
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0.7, -0.3),
          radius: 1.2,
          colors: [Color(0xFF1B1707), AppColors.obsidian],
        ),
      ),
      child: Stack(
        children: [
          const Positioned.fill(
            child: IgnorePointer(child: CustomPaint(painter: _GridPainter())),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(
              pad,
              wide ? 120 : 108,
              pad,
              wide ? 72 : 48,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: Responsive.contentMax,
                ),
                child: FadeTransition(
                  opacity: _fade,
                  child: wide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(flex: 11, child: text),
                            const SizedBox(width: 24),
                            Expanded(
                              flex: 9,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: illustration,
                              ),
                            ),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            text,
                            const SizedBox(height: 40),
                            Center(child: illustration),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText({
    required this.wide,
    required this.mobile,
    required this.onPrimary,
    required this.onSecondary,
  });

  final bool wide;
  final bool mobile;
  final VoidCallback onPrimary;
  final VoidCallback onSecondary;

  @override
  Widget build(BuildContext context) {
    final brandSize = wide ? 92.0 : (mobile ? 46.0 : 72.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(99),
            border: Border.all(color: AppColors.yellow.withValues(alpha: 0.4)),
            color: AppColors.yellow.withValues(alpha: 0.07),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: AppColors.yellow,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  StudioContent.tagline.toUpperCase(),
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w700,
                    color: AppColors.yellow,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        Semantics(
          header: true,
          label: StudioContent.brand,
          child: ExcludeSemantics(
            child: Text(
              'ZYRO\nAPP STUDIO',
              style: GoogleFonts.syne(
                fontSize: brandSize,
                fontWeight: FontWeight.w800,
                height: 0.96,
                letterSpacing: -1,
                color: AppColors.alabaster,
              ),
            ),
          ),
        ),
        const SizedBox(height: 28),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Text(
            StudioContent.headline,
            style: GoogleFonts.plusJakartaSans(
              fontSize: wide ? 24 : 19,
              height: 1.4,
              fontWeight: FontWeight.w600,
              color: AppColors.yellow,
            ),
          ),
        ),
        const SizedBox(height: 18),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(
            StudioContent.description,
            style: GoogleFonts.plusJakartaSans(
              fontSize: wide ? 16 : 15,
              height: 1.75,
              color: AppColors.titanium,
            ),
          ),
        ),
        const SizedBox(height: 36),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            StudioButton(label: 'Start a Project', onPressed: onPrimary),
            StudioButton(
              label: 'Explore Our Work',
              filled: false,
              icon: Icons.north_east_rounded,
              onPressed: onSecondary,
            ),
          ],
        ),
      ],
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.alabaster.withValues(alpha: 0.035)
      ..strokeWidth = 1;
    const gap = 64.0;
    for (var x = 0.0; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _GridPainter oldDelegate) => false;
}
