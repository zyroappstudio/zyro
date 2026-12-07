import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/content.dart';
import '../theme/app_colors.dart';
import 'hover_card.dart';
import 'responsive.dart';
import 'section_shell.dart';
import 'split_backdrop.dart';
import 'viewport_progress.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= Responsive.tabletMax;

    final story = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          eyebrow: 'About',
          title: 'A digital development studio focused on quality.',
          light: true,
        ),
        const SizedBox(height: 24),
        Reveal(
          dy: 30,
          scaleFrom: 1,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _para(
                'ZYRO APP STUDIO designs and builds websites, mobile apps and '
                'custom software for businesses that want products which '
                'look sharp, run fast and grow with them.',
              ),
              const SizedBox(height: 16),
              _para(
                'We care about the details — clean code, thoughtful design '
                'and honest communication — and we plan every project for '
                'the scale you are aiming for, not just the launch day.',
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.place_outlined,
                    size: 18,
                    color: AppColors.yellow,
                  ),
                  const SizedBox(width: 10),
                  Flexible(
                    child: Text(
                      'Based in ${StudioContent.location} · working with '
                      'clients in India and abroad',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13.5,
                        color: AppColors.obsidian,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );

    final pillars = Column(
      children: [
        for (var i = 0; i < StudioContent.aboutPillars.length; i++) ...[
          if (i > 0) const SizedBox(height: 16),
          Reveal(
            dy: 36,
            delay: i * 0.1,
            child: _PillarCard(pillar: StudioContent.aboutPillars[i]),
          ),
        ],
      ],
    );

    return SectionShell(
      light: true,
      // Left paper / right black so the story stays on white and cards on black.
      split: SplitBackdropStyle.vertical,
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: story),
                const SizedBox(width: 64),
                Expanded(flex: 5, child: pillars),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [story, const SizedBox(height: 40), pillars],
            ),
    );
  }

  static Widget _para(String text) => Text(
    text,
    style: GoogleFonts.plusJakartaSans(
      fontSize: 16,
      height: 1.75,
      color: AppColors.inkMuted,
    ),
  );
}

class _PillarCard extends StatelessWidget {
  const _PillarCard({required this.pillar});

  final Pillar pillar;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      padding: const EdgeInsets.all(24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: AppColors.yellow.withValues(alpha: 0.1),
              border: Border.all(
                color: AppColors.yellow.withValues(alpha: 0.35),
              ),
            ),
            child: Icon(pillar.icon, color: AppColors.yellow, size: 24),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  pillar.title,
                  style: GoogleFonts.syne(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: AppColors.alabaster,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  pillar.body,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    height: 1.65,
                    color: AppColors.titanium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
