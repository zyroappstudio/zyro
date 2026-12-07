import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/content.dart';
import '../theme/app_colors.dart';
import '../widgets/clinic_mobile_demo.dart';
import '../widgets/demo_mobile_apps.dart';
import '../widgets/demo_web_screens.dart';

/// Shows the illustrative demo screens for one project.
class DemoScreensPage extends StatelessWidget {
  const DemoScreensPage({super.key, required this.style});

  final DemoStyle style;

  static Route<void> route(DemoStyle style) {
    return MaterialPageRoute<void>(builder: (_) => DemoScreensPage(style: style));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.obsidian,
      appBar: AppBar(
        backgroundColor: AppColors.charcoal,
        foregroundColor: AppColors.alabaster,
        elevation: 0,
        title: Text(
          '${style.title} — Demo Screens',
          style: GoogleFonts.syne(fontWeight: FontWeight.w700, letterSpacing: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        child: Center(
          child: Column(
            children: [
              switch (style) {
                DemoStyle.studioSite => const StudioSiteDemo(),
                DemoStyle.dashboard => const DashboardDemo(),
                DemoStyle.storefront => const StorefrontDemo(),
                DemoStyle.clinic => const ClinicMobileDemo(),
                DemoStyle.queue => const QueueMobileDemo(),
                DemoStyle.fitness => const FitnessMobileDemo(),
              },
              const SizedBox(height: 28),
              Text(
                'Illustrative interface mock-ups for demonstration only.',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 12,
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
