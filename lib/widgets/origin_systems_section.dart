import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/content.dart';
import '../theme/app_colors.dart';
import 'responsive.dart';
import 'split_backdrop.dart';
import 'viewport_progress.dart';

/// Editorial board: oversized "Origin Systems" type with three tall
/// capability cards (Web / Mobile / Cloud) floating over the headline.
class OriginSystemsSection extends StatelessWidget {
  const OriginSystemsSection({super.key, required this.onWorkInfo});

  final VoidCallback onWorkInfo;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final pad = Responsive.pagePadding(size.width);
    final tall = math.max(size.height, 720.0);

    return SizedBox(
      width: double.infinity,
      height: tall,
      child: SplitBackdrop(
        style: SplitBackdropStyle.diagonalDown,
        child: Padding(
          padding: EdgeInsets.fromLTRB(pad, 108, pad, 48),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: Responsive.contentMax),
              child: Reveal(
                dy: 28,
                scaleFrom: 1,
                child: _Board(onWorkInfo: onWorkInfo),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Board extends StatelessWidget {
  const _Board({required this.onWorkInfo});

  final VoidCallback onWorkInfo;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth >= 900;
        final mobile = c.maxWidth < Responsive.mobileMax;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Flexible(
                  child: Text(
                    StudioContent.brand,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: mobile ? 16 : 20,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.4,
                      color: AppColors.obsidian,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                InkWell(
                  onTap: onWorkInfo,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Work Info',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.alabaster.withValues(alpha: 0.88),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          Icons.north_east_rounded,
                          size: 14,
                          color: AppColors.alabaster.withValues(alpha: 0.7),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: wide
                  ? _WideStage(width: c.maxWidth)
                  : _CompactStage(width: c.maxWidth, mobile: mobile),
            ),
          ],
        );
      },
    );
  }
}

class _WideStage extends StatelessWidget {
  const _WideStage({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    final cardW = (width * 0.16).clamp(148.0, 196.0);
    final cardH = cardW * 2.15;
    final titleSize = (width * 0.118).clamp(72.0, 128.0);

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        // Oversized headline sits behind the cards; dual-tone follows the split.
        Positioned.fill(
          child: DualTone(
            style: SplitBackdropStyle.diagonalDown,
            builder: (ink) => Align(
              alignment: const Alignment(-0.05, -0.08),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Text(
                      'Origin Systems',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: titleSize,
                        fontWeight: FontWeight.w500,
                        height: 0.95,
                        letterSpacing: -1.5,
                        color: ink,
                      ),
                    ),
                    Positioned(
                      left: titleSize * 0.02,
                      top: titleSize * 0.38,
                      child: const _FocusDot(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        // Floating capability cards.
        Align(
          alignment: const Alignment(0.08, 0.22),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CapabilityCard(
                width: cardW,
                height: cardH,
                label: 'WEB',
                title: 'Web',
                icon: Icons.desktop_windows_rounded,
                gradient: const [
                  Color(0xFF1A1408),
                  Color(0xFF5A4200),
                  Color(0xFFFFD60A),
                ],
              ),
              SizedBox(width: cardW * 0.18),
              Transform.translate(
                offset: Offset(0, cardH * 0.12),
                child: _CapabilityCard(
                  width: cardW,
                  height: cardH,
                  label: 'MOBILE',
                  title: 'Mobile',
                  icon: Icons.smartphone_rounded,
                  gradient: const [
                    Color(0xFF0A1630),
                    Color(0xFF1347B8),
                    Color(0xFF2F7BFF),
                  ],
                ),
              ),
              SizedBox(width: cardW * 0.18),
              _CapabilityCard(
                width: cardW,
                height: cardH,
                label: 'CLOUD',
                title: 'Cloud',
                icon: Icons.cloud_outlined,
                gradient: const [
                  Color(0xFF1C1C1E),
                  Color(0xFF6E6E72),
                  Color(0xFFE8E8EA),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CompactStage extends StatelessWidget {
  const _CompactStage({required this.width, required this.mobile});

  final double width;
  final bool mobile;

  @override
  Widget build(BuildContext context) {
    final cardW = mobile
        ? ((width - 24) / 3).clamp(88.0, 120.0)
        : (width * 0.22).clamp(120.0, 160.0);
    final cardH = cardW * 2.05;
    final titleSize = mobile ? 42.0 : 64.0;

    return Column(
      children: [
        Expanded(
          flex: 4,
          child: DualTone(
            style: SplitBackdropStyle.diagonalDown,
            builder: (ink) => Align(
              alignment: Alignment.centerLeft,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Text(
                      'Origin\nSystems',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: titleSize,
                        fontWeight: FontWeight.w500,
                        height: 0.96,
                        letterSpacing: -1,
                        color: ink,
                      ),
                    ),
                    const Positioned(left: 4, top: 28, child: _FocusDot()),
                  ],
                ),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 6,
          child: Align(
            alignment: Alignment.topCenter,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _CapabilityCard(
                    width: cardW,
                    height: cardH,
                    label: 'WEB',
                    title: 'Web',
                    icon: Icons.desktop_windows_rounded,
                    gradient: const [
                      Color(0xFF1A1408),
                      Color(0xFF5A4200),
                      Color(0xFFFFD60A),
                    ],
                  ),
                  SizedBox(width: cardW * 0.12),
                  Transform.translate(
                    offset: Offset(0, cardH * 0.1),
                    child: _CapabilityCard(
                      width: cardW,
                      height: cardH,
                      label: 'MOBILE',
                      title: 'Mobile',
                      icon: Icons.smartphone_rounded,
                      gradient: const [
                        Color(0xFF0A1630),
                        Color(0xFF1347B8),
                        Color(0xFF2F7BFF),
                      ],
                    ),
                  ),
                  SizedBox(width: cardW * 0.12),
                  _CapabilityCard(
                    width: cardW,
                    height: cardH,
                    label: 'CLOUD',
                    title: 'Cloud',
                    icon: Icons.cloud_outlined,
                    gradient: const [
                      Color(0xFF1C1C1E),
                      Color(0xFF6E6E72),
                      Color(0xFFE8E8EA),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FocusDot extends StatelessWidget {
  const _FocusDot();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.yellow, width: 2),
            ),
          ),
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.blue,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );
  }
}

class _CapabilityCard extends StatefulWidget {
  const _CapabilityCard({
    required this.width,
    required this.height,
    required this.label,
    required this.title,
    required this.icon,
    required this.gradient,
  });

  final double width;
  final double height;
  final String label;
  final String title;
  final IconData icon;
  final List<Color> gradient;

  @override
  State<_CapabilityCard> createState() => _CapabilityCardState();
}

class _CapabilityCardState extends State<_CapabilityCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final radius = (widget.width * 0.18).clamp(18.0, 32.0);

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 220),
        scale: _hover ? 1.035 : 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: widget.width,
          height: widget.height,
          padding: EdgeInsets.fromLTRB(
            widget.width * 0.12,
            widget.width * 0.14,
            widget.width * 0.12,
            widget.width * 0.14,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: widget.gradient,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: _hover ? 0.28 : 0.18),
                blurRadius: _hover ? 36 : 28,
                offset: Offset(0, _hover ? 22 : 16),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: (widget.width * 0.09).clamp(9.0, 13.0),
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2.2,
                  color: AppColors.yellow,
                ),
              ),
              const Spacer(),
              Icon(
                widget.icon,
                size: (widget.width * 0.16).clamp(16.0, 28.0),
                color: Colors.white.withValues(alpha: 0.95),
              ),
              SizedBox(height: widget.width * 0.06),
              Text(
                widget.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: (widget.width * 0.12).clamp(12.0, 20.0),
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
