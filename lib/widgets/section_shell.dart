import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import 'responsive.dart';
import 'split_backdrop.dart';
import 'viewport_progress.dart';

/// Consistent section frame: background, page padding, max content width.
class SectionShell extends StatelessWidget {
  const SectionShell({
    super.key,
    required this.child,
    this.background,
    this.light = false,
    this.topBorder = true,
    this.split,
    this.splitFlip = false,
  });

  final Widget child;

  /// Explicit override. When null, uses [light] to pick paper vs obsidian.
  final Color? background;
  final bool light;
  final bool topBorder;

  /// When set, paints a half white / half black split behind the section.
  final SplitBackdropStyle? split;
  final bool splitFlip;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final vertical = width < Responsive.mobileMax
        ? 72.0
        : width < Responsive.tabletMax
        ? 96.0
        : 120.0;
    final bg = background ?? (light ? AppColors.paper : AppColors.obsidian);
    final borderColor = light || split != null
        ? AppColors.obsidian.withValues(alpha: 0.08)
        : AppColors.line;

    Widget content = Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.pagePadding(width),
        vertical: vertical,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Responsive.contentMax),
          child: child,
        ),
      ),
    );

    if (split != null) {
      content = SplitBackdrop(
        style: split!,
        flip: splitFlip,
        child: content,
      );
    } else {
      content = ColoredBox(color: bg, child: content);
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        border: topBorder ? Border(top: BorderSide(color: borderColor)) : null,
      ),
      child: content,
    );
  }
}

/// Eyebrow + title + optional intro, revealed together as they scroll in.
class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.eyebrow,
    required this.title,
    this.intro,
    this.maxWidth = 720,
    this.light = false,
  });

  final String eyebrow;
  final String title;
  final String? intro;
  final double maxWidth;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= Responsive.tabletMax;
    final titleColor = light ? AppColors.obsidian : AppColors.alabaster;
    final introColor = light ? AppColors.inkMuted : AppColors.titanium;

    return Reveal(
      dy: 36,
      scaleFrom: 1,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 28, height: 2, color: AppColors.yellow),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    eyebrow.toUpperCase(),
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      letterSpacing: 2.4,
                      fontWeight: FontWeight.w700,
                      color: light ? AppColors.obsidian : AppColors.yellow,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Semantics(
              header: true,
              child: Text(
                title,
                style: GoogleFonts.syne(
                  fontSize: wide ? 44 : 30,
                  fontWeight: FontWeight.w800,
                  height: 1.1,
                  color: titleColor,
                ),
              ),
            ),
            if (intro != null) ...[
              const SizedBox(height: 16),
              Text(
                intro!,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: wide ? 17 : 15,
                  height: 1.7,
                  color: introColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
