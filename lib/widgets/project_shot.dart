import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/content.dart';
import '../theme/app_colors.dart';
import 'demo_photo.dart';

/// Cover photo for each project preview on the main Work grid.
String coverFor(DemoStyle style) => switch (style) {
  DemoStyle.studioSite => DemoStock.workspace,
  DemoStyle.dashboard => DemoStock.workspace,
  DemoStyle.storefront => DemoStock.fashionHero,
  DemoStyle.clinic => DemoStock.doctorWoman,
  DemoStyle.queue => DemoStock.cafe,
  DemoStyle.fitness => DemoStock.gym,
};

List<Color> coverFallback(DemoStyle style) => switch (style) {
  DemoStyle.clinic => const [Color(0xFF9CB9C7), Color(0xFF6E96AB)],
  DemoStyle.queue => const [Color(0xFFEFEAFF), Color(0xFF5B3DF5)],
  DemoStyle.fitness => const [Color(0xFF2A3A0A), Color(0xFFC6F432)],
  DemoStyle.storefront => const [Color(0xFFF3D9C4), Color(0xFFE4572E)],
  DemoStyle.dashboard => const [Color(0xFF1C1C1E), Color(0xFF2F7BFF)],
  DemoStyle.studioSite => const [Color(0xFF2F7BFF), Color(0xFFFFD60A)],
};

IconData coverIcon(DemoStyle style) => switch (style) {
  DemoStyle.clinic => Icons.medical_services_outlined,
  DemoStyle.queue => Icons.local_cafe_outlined,
  DemoStyle.fitness => Icons.fitness_center_rounded,
  DemoStyle.storefront => Icons.storefront_outlined,
  DemoStyle.dashboard => Icons.dashboard_outlined,
  DemoStyle.studioSite => Icons.bolt_rounded,
};

/// Preview image for a project on the main screen.
/// Uses Unsplash stock photos to match each demo; falls back to a soft gradient.
class ProjectShot extends StatelessWidget {
  const ProjectShot({super.key, required this.project});

  final Project project;

  static const _w = 400.0;
  static const _h = 250.0;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: AspectRatio(
        aspectRatio: _w / _h,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: FittedBox(
            fit: BoxFit.cover,
            child: SizedBox(
              width: _w,
              height: _h,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  DemoPhoto(
                    url: coverFor(project.demo),
                    fallbackColors: coverFallback(project.demo),
                    fallbackIcon: coverIcon(project.demo),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.15),
                          Colors.black.withValues(alpha: 0.55),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: project.kind == ProjectKind.mobile
                        ? _Phone(
                            title: project.title,
                            photoUrl: coverFor(project.demo),
                            fallback: coverFallback(project.demo),
                            icon: coverIcon(project.demo),
                          )
                        : _Browser(
                            title: project.title,
                            photoUrl: coverFor(project.demo),
                            fallback: coverFallback(project.demo),
                            icon: coverIcon(project.demo),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Browser extends StatelessWidget {
  const _Browser({
    required this.title,
    required this.photoUrl,
    required this.fallback,
    required this.icon,
  });

  final String title;
  final String photoUrl;
  final List<Color> fallback;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      height: 196,
      decoration: BoxDecoration(
        color: AppColors.obsidian,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.alabaster.withValues(alpha: 0.18)),
        boxShadow: const [
          BoxShadow(color: Colors.black, blurRadius: 28, offset: Offset(0, 14)),
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 22,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                for (final c in const [
                  Color(0xFF666666),
                  Color(0xFF888888),
                  AppColors.yellow,
                ]) ...[
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 5),
                ],
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 8,
                      color: AppColors.muted,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    DemoPhoto(
                      url: photoUrl,
                      fallbackColors: fallback,
                      fallbackIcon: icon,
                    ),
                    Positioned(
                      left: 10,
                      right: 10,
                      bottom: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.syne(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: AppColors.alabaster,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Phone extends StatelessWidget {
  const _Phone({
    required this.title,
    required this.photoUrl,
    required this.fallback,
    required this.icon,
  });

  final String title;
  final String photoUrl;
  final List<Color> fallback;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 216,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: AppColors.obsidian,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.alabaster.withValues(alpha: 0.28),
          width: 1.6,
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black, blurRadius: 28, offset: Offset(0, 14)),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Stack(
          fit: StackFit.expand,
          children: [
            DemoPhoto(
              url: photoUrl,
              fallbackColors: fallback,
              fallbackIcon: icon,
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.05),
                    Colors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.syne(
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      color: AppColors.alabaster,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.yellow,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'DEMO',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 8,
                        fontWeight: FontWeight.w800,
                        color: AppColors.obsidian,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
