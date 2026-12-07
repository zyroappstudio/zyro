import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/content.dart';
import '../theme/app_colors.dart';
import 'bs_monogram.dart';
import 'responsive.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key, required this.onNav});

  final void Function(String id) onNav;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= Responsive.tabletMax;

    final brand = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const BsMonogram(size: 36),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                StudioContent.brand,
                style: GoogleFonts.syne(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2.4,
                  color: AppColors.alabaster,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          StudioContent.tagline,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            color: AppColors.yellow,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Websites · Mobile apps · Custom software',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 13,
            color: AppColors.muted,
          ),
        ),
      ],
    );

    final links = Wrap(
      spacing: 8,
      runSpacing: 4,
      children: [
        for (final item in StudioContent.nav)
          TextButton(
            onPressed: () => onNav(item.id),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.titanium,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            ),
            child: Text(
              item.label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.pagePadding(width),
        vertical: 48,
      ),
      decoration: const BoxDecoration(
        color: AppColors.obsidian,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Responsive.contentMax),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (wide)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: brand),
                    Expanded(
                      child: Align(
                        alignment: Alignment.topRight,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 460),
                          child: links,
                        ),
                      ),
                    ),
                  ],
                )
              else ...[
                brand,
                const SizedBox(height: 24),
                links,
              ],
              const SizedBox(height: 32),
              const Divider(color: AppColors.line, height: 1),
              const SizedBox(height: 20),
              Wrap(
                spacing: 24,
                runSpacing: 6,
                children: [
                  Text(
                    '© ${DateTime.now().year} ${StudioContent.brand}. '
                    'All rights reserved.',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                  Text(
                    StudioContent.location,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
