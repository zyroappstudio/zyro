import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/content.dart';
import '../theme/app_colors.dart';
import 'hover_card.dart';
import 'responsive.dart';
import 'section_shell.dart';
import 'viewport_progress.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key, required this.onEnquire});

  /// Called with the service title when a card is activated.
  final void Function(ServiceItem service) onEnquire;

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'Services',
            title: 'Everything you need to launch and grow online.',
            intro:
                'From the first screen to the final release, one studio '
                'handles design, development and delivery.',
          ),
          const SizedBox(height: 56),
          ResponsiveGrid(
            minItemWidth: 340,
            children: [
              for (final s in StudioContent.services)
                Reveal(
                  dy: 44,
                  autoStagger: true,
                  child: _ServiceCard(service: s, onTap: () => onEnquire(s)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({required this.service, required this.onTap});

  final ServiceItem service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      onTap: onTap,
      semanticLabel: '${service.title}. Enquire about this service.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: AppColors.yellow.withValues(alpha: 0.1),
              border: Border.all(
                color: AppColors.yellow.withValues(alpha: 0.35),
              ),
            ),
            child: Icon(service.icon, color: AppColors.yellow, size: 26),
          ),
          const SizedBox(height: 22),
          Text(
            service.title,
            style: GoogleFonts.syne(
              fontSize: 21,
              fontWeight: FontWeight.w700,
              height: 1.2,
              color: AppColors.alabaster,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            service.description,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14.5,
              height: 1.65,
              color: AppColors.titanium,
            ),
          ),
          const SizedBox(height: 18),
          for (final p in service.points)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: AppColors.yellow,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      p,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 13.5,
                        color: AppColors.alabaster,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const Spacer(),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (final t in service.stack) TechChip(t)],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Text(
                'Enquire',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.yellow,
                ),
              ),
              const SizedBox(width: 8),
              const Icon(
                Icons.arrow_forward_rounded,
                size: 16,
                color: AppColors.yellow,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Small pill used for technology tags.
class TechChip extends StatelessWidget {
  const TechChip(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: AppColors.line),
        color: AppColors.alabaster.withValues(alpha: 0.04),
      ),
      child: Text(
        label,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.titanium,
        ),
      ),
    );
  }
}
