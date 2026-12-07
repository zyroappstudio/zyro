import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

/// A row/wrap of phone-framed screens. Each screen is drawn at 320x640 and is
/// scaled down when the available width is smaller.
class DemoPhones extends StatelessWidget {
  const DemoPhones({
    super.key,
    required this.screens,
    this.background = Colors.white,
    this.glow = AppColors.blue,
    this.labels,
  });

  final List<Widget> screens;
  final Color background;
  final Color glow;

  /// Optional caption shown under each screen.
  final List<String>? labels;

  static const phoneW = 320.0;
  static const phoneH = 640.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth;
        final scale = maxW >= phoneW ? 1.0 : maxW / phoneW;
        return Wrap(
          alignment: WrapAlignment.center,
          spacing: 28,
          runSpacing: 32,
          children: [
            for (var i = 0; i < screens.length; i++)
              SizedBox(
                width: phoneW * scale,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: phoneW * scale,
                      height: phoneH * scale,
                      child: FittedBox(
                        fit: BoxFit.contain,
                        child: _Frame(
                          background: background,
                          glow: glow,
                          child: screens[i],
                        ),
                      ),
                    ),
                    if (labels != null && i < labels!.length) ...[
                      const SizedBox(height: 12),
                      Text(
                        labels![i],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.6,
                          color: AppColors.titanium,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Frame extends StatelessWidget {
  const _Frame({
    required this.child,
    required this.background,
    required this.glow,
  });

  final Widget child;
  final Color background;
  final Color glow;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: DemoPhones.phoneW,
      height: DemoPhones.phoneH,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(36),
        border: Border.all(color: const Color(0xFF2A2A2C), width: 3),
        boxShadow: [
          BoxShadow(
            color: glow.withValues(alpha: 0.3),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(33),
        child: child,
      ),
    );
  }
}

/// A browser window containing one web screen. The content is laid out at a
/// minimum design width and scaled down on narrow viewports.
class DemoBrowser extends StatelessWidget {
  const DemoBrowser({
    super.key,
    required this.url,
    required this.child,
    this.background = const Color(0xFF12141A),
    this.height = 480,
    this.light = false,
  });

  final String url;
  final Widget child;
  final Color background;
  final double height;
  final bool light;

  static const minWidth = 600.0;
  static const maxWidth = 980.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < minWidth) {
          final scale = constraints.maxWidth / minWidth;
          return SizedBox(
            width: constraints.maxWidth,
            height: height * scale,
            child: FittedBox(
              fit: BoxFit.contain,
              child: SizedBox(width: minWidth, child: _frame()),
            ),
          );
        }
        return ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: maxWidth),
          child: _frame(),
        );
      },
    );
  }

  Widget _dot(Color c) => Container(
    width: 10,
    height: 10,
    decoration: BoxDecoration(color: c, shape: BoxShape.circle),
  );

  Widget _frame() {
    final barColor = light ? const Color(0xFFEDEFF2) : AppColors.obsidian;
    final fieldColor = light ? Colors.white : AppColors.surface;
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(13),
        child: Column(
          children: [
            Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              color: barColor,
              child: Row(
                children: [
                  _dot(const Color(0xFFE57373)),
                  const SizedBox(width: 6),
                  _dot(AppColors.yellow),
                  const SizedBox(width: 6),
                  _dot(const Color(0xFF81C784)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Container(
                      height: 24,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: fieldColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        url,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: light ? const Color(0xFF6B7280) : AppColors.muted,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}

/// Small uppercase caption used above each demo screen.
class DemoCaption extends StatelessWidget {
  const DemoCaption(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 12,
          letterSpacing: 2,
          fontWeight: FontWeight.w700,
          color: AppColors.yellow,
        ),
      ),
    );
  }
}
