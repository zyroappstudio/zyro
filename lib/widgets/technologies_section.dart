import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/content.dart';
import '../theme/app_colors.dart';
import 'hover_card.dart';
import 'responsive.dart';
import 'section_shell.dart';
import 'viewport_progress.dart';

class TechnologiesSection extends StatelessWidget {
  const TechnologiesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      background: AppColors.charcoal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'Technologies',
            title: 'The tools we build with.',
            intro:
                'A focused, modern stack that our team uses on its own '
                'projects — chosen for speed, reliability and long-term '
                'maintainability.',
          ),
          const SizedBox(height: 56),
          ResponsiveGrid(
            minItemWidth: 250,
            maxColumns: 4,
            spacing: 18,
            children: [
              for (final g in StudioContent.techGroups)
                Reveal(dy: 40, autoStagger: true, child: _TechCard(group: g)),
            ],
          ),
        ],
      ),
    );
  }
}

class _TechCard extends StatelessWidget {
  const _TechCard({required this.group});

  final TechGroup group;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(24),
      radius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(group.icon, color: AppColors.yellow, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  group.label,
                  style: GoogleFonts.syne(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.alabaster,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 8,
            runSpacing: 10,
            children: [
              for (final item in group.items)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: AppColors.yellow.withValues(alpha: 0.07),
                    border: Border.all(
                      color: AppColors.yellow.withValues(alpha: 0.22),
                    ),
                  ),
                  child: Text(
                    item,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.alabaster,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
