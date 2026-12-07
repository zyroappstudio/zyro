import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/content.dart';
import '../pages/demo_screens_page.dart';
import '../theme/app_colors.dart';
import 'buttons.dart';
import 'hover_card.dart';
import 'project_shot.dart';
import 'responsive.dart';
import 'section_shell.dart';
import 'services_section.dart' show TechChip;
import 'viewport_progress.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key, required this.onStartSimilar});

  /// Invoked when a visitor asks for a project like the one they viewed.
  final VoidCallback onStartSimilar;

  @override
  Widget build(BuildContext context) {
    return SectionShell(
      background: AppColors.charcoal,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            eyebrow: 'Work',
            title: 'Selected projects and sample builds.',
            intro:
                'A look at how we design and build. Each card is clearly '
                'marked as a studio project or a sample build — we never '
                'present sample work as client work.',
          ),
          const SizedBox(height: 56),
          ResponsiveGrid(
            minItemWidth: 340,
            children: [
              for (final p in StudioContent.projects)
                Reveal(
                  dy: 44,
                  autoStagger: true,
                  child: _ProjectCard(
                    project: p,
                    onView: () => showProjectDialog(
                      context,
                      p,
                      onStartSimilar: onStartSimilar,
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

class StatusBadge extends StatelessWidget {
  const StatusBadge(this.status, {super.key});

  final ProjectStatus status;

  @override
  Widget build(BuildContext context) {
    final real = status == ProjectStatus.studio;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(99),
        color: real ? AppColors.yellow : Colors.transparent,
        border: Border.all(color: real ? AppColors.yellow : AppColors.muted),
      ),
      child: Text(
        status.label,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.4,
          color: real ? AppColors.obsidian : AppColors.titanium,
        ),
      ),
    );
  }
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project, required this.onView});

  final Project project;
  final VoidCallback onView;

  @override
  Widget build(BuildContext context) {
    return HoverCard(
      onTap: onView,
      semanticLabel: 'View project: ${project.title}',
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProjectShot(project: project),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 22, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StatusBadge(project.status),
                const SizedBox(height: 14),
                Text(
                  project.title,
                  style: GoogleFonts.syne(
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                    color: AppColors.alabaster,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  project.summary,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    height: 1.65,
                    color: AppColors.titanium,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final t in project.tags) TechChip(t)],
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Text(
                      'View Project',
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
          ),
        ],
      ),
    );
  }
}

Future<void> showProjectDialog(
  BuildContext context,
  Project project, {
  required VoidCallback onStartSimilar,
}) {
  return showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.8),
    builder: (dialogContext) => _ProjectDialog(
      project: project,
      onStartSimilar: () {
        Navigator.of(dialogContext).pop();
        onStartSimilar();
      },
    ),
  );
}

class _ProjectDialog extends StatelessWidget {
  const _ProjectDialog({required this.project, required this.onStartSimilar});

  final Project project;
  final VoidCallback onStartSimilar;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 860;

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        StatusBadge(project.status),
        const SizedBox(height: 16),
        Semantics(
          header: true,
          child: Text(
            project.title,
            style: GoogleFonts.syne(
              fontSize: wide ? 30 : 24,
              fontWeight: FontWeight.w800,
              height: 1.15,
              color: AppColors.alabaster,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          project.summary,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 15,
            height: 1.7,
            color: AppColors.titanium,
          ),
        ),
        const SizedBox(height: 20),
        for (final d in project.details)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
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
                    d,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 14,
                      height: 1.55,
                      color: AppColors.alabaster,
                    ),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [for (final t in project.tags) TechChip(t)],
        ),
        if (project.status == ProjectStatus.sample) ...[
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: AppColors.alabaster.withValues(alpha: 0.04),
              border: Border.all(color: AppColors.line),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  size: 18,
                  color: AppColors.muted,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'This is a studio-built sample created to demonstrate our '
                    'approach. It is not a client project.',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12.5,
                      height: 1.55,
                      color: AppColors.muted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 24),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            if (project.liveUrl != null)
              StudioButton(
                label: 'Open Live Site',
                icon: Icons.north_east_rounded,
                compact: true,
                onPressed: () => launchUrl(Uri.parse(project.liveUrl!)),
              ),
            StudioButton(
              label: 'Start a Similar Project',
              compact: true,
              onPressed: onStartSimilar,
            ),
            StudioButton(
              label: 'See Demo Screens',
              filled: false,
              icon: Icons.visibility_outlined,
              compact: true,
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).push(
                  DemoScreensPage.route(project.demo),
                );
              },
            ),
          ],
        ),
      ],
    );

    return Dialog(
      backgroundColor: AppColors.charcoal,
      insetPadding: EdgeInsets.symmetric(
        horizontal: wide ? 40 : 14,
        vertical: 24,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: AppColors.line),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 960),
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: EdgeInsets.all(wide ? 32 : 20),
              child: wide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 5, child: ProjectShot(project: project)),
                        const SizedBox(width: 32),
                        Expanded(flex: 6, child: details),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 28),
                        ProjectShot(project: project),
                        const SizedBox(height: 24),
                        details,
                      ],
                    ),
            ),
            Positioned(
              top: 6,
              right: 6,
              child: IconButton(
                tooltip: 'Close',
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.close_rounded,
                  color: AppColors.titanium,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
