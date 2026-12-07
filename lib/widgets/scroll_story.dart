import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

double _seg(double v, double a, double b) =>
    ((v - a) / (b - a)).clamp(0.0, 1.0);
double _ease(double t) => Curves.easeInOutCubic.transform(t);
double _lerp(double a, double b, double t) => a + (b - a) * t;

/// A sticky, scroll-scrubbed "video": the screen stays fixed for a while as
/// you scroll, three scenes play forward, and they rewind when you scroll up.
///
/// Built with [SliverLayoutBuilder] so progress is computed during layout from
/// the live scroll offset — no one-frame lag — and the section releases the
/// viewport once the story is over (unlike a permanently pinned header).
class ScrollStorySliver extends StatelessWidget {
  const ScrollStorySliver({super.key, this.travelScreens = 2.4});

  /// How many screen-heights of scrolling the story lasts.
  final double travelScreens;

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final viewport = constraints.viewportMainAxisExtent;
        final travel = viewport * travelScreens;
        final sticky = constraints.scrollOffset.clamp(0.0, travel);
        final reduced = MediaQuery.disableAnimationsOf(context);

        return SliverToBoxAdapter(
          child: SizedBox(
            height: viewport + travel,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  top: sticky,
                  height: viewport,
                  // Decorative animation: one static label for assistive tech
                  // instead of nodes that move with every scroll tick.
                  child: Semantics(
                    container: true,
                    label:
                        'How we work: design that converts, built for web '
                        'and mobile, live on cloud and ready to scale.',
                    excludeSemantics: true,
                    child: _StoryView(progress: reduced ? 1 : sticky / travel),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Scene {
  const _Scene(this.label, this.title, this.body);

  final String label;
  final String title;
  final String body;
}

const _scenes = [
  _Scene(
    '01 — DESIGN',
    'Design that\nconverts.',
    'Responsive layouts, design systems and motion planned in detail '
        'before a single line ships.',
  ),
  _Scene(
    '02 — BUILD',
    'Built for web\n& mobile.',
    'Flutter, Node.js and PostgreSQL delivered as one coherent product — '
        'one team, one codebase.',
  ),
  _Scene(
    '03 — SHIP',
    'Live on cloud,\nready to scale.',
    'CI/CD, AWS deployment and store release — handed over clean, '
        'documented and yours.',
  ),
];

class _StoryView extends StatelessWidget {
  const _StoryView({required this.progress});

  final double progress;

  @override
  Widget build(BuildContext context) {
    // Scenes finish at ~94% so the last frame holds briefly before release.
    final s = (progress / 0.94).clamp(0.0, 1.0) * 3;
    final scene = math.min(2, s.floor());

    return ColoredBox(
      color: AppColors.obsidian,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _BackdropPainter(progress, s)),
          ),
          Positioned.fill(
            child: LayoutBuilder(
              builder: (context, c) {
                final wide = c.maxWidth >= 900;
                final text = _StoryText(s: s, wide: wide);
                final stage = FittedBox(
                  fit: BoxFit.contain,
                  child: SizedBox(width: 560, height: 440, child: _Stage(s: s)),
                );
                if (wide) {
                  return Row(
                    children: [
                      Expanded(
                        flex: 5,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(56, 96, 24, 90),
                          child: text,
                        ),
                      ),
                      Expanded(
                        flex: 6,
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(0, 80, 40, 70),
                          child: stage,
                        ),
                      ),
                    ],
                  );
                }
                return Column(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 92, 24, 0),
                        child: text,
                      ),
                    ),
                    Expanded(
                      flex: 5,
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(12, 0, 12, 64),
                        child: stage,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          // Scene rail + counter
          Positioned(
            left: MediaQuery.sizeOf(context).width >= 900 ? 56 : 24,
            bottom: 32,
            child: Row(
              children: [
                Text(
                  '0${scene + 1} / 03',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w700,
                    color: AppColors.yellow,
                  ),
                ),
                const SizedBox(width: 16),
                for (var i = 0; i < 3; i++) ...[
                  SizedBox(
                    width: 52,
                    height: 3,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: ColoredBox(
                            color: AppColors.alabaster.withValues(alpha: 0.14),
                          ),
                        ),
                        Positioned.fill(
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: _seg(s, i.toDouble(), i + 1.0),
                            child: const ColoredBox(color: AppColors.yellow),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
          // Scroll hint — fades out as soon as the motion starts.
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: 1 - _seg(progress, 0, 0.05),
              child: Center(
                child: Text(
                  'SCROLL  ↓',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    letterSpacing: 3,
                    color: AppColors.titanium,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryText extends StatelessWidget {
  const _StoryText({required this.s, required this.wide});

  final double s;
  final bool wide;

  double _alpha(int i) {
    final d = s - (i + 0.5);
    var a = 1.0;
    if (d > 0.35 && i < _scenes.length - 1) {
      a = 1 - ((d - 0.35) / 0.15).clamp(0.0, 1.0);
    }
    if (d < -0.35 && i > 0) {
      a = 1 - ((-d - 0.35) / 0.15).clamp(0.0, 1.0);
    }
    return a;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (var i = 0; i < _scenes.length; i++)
          Align(
            alignment: Alignment.centerLeft,
            child: Opacity(
              opacity: _alpha(i),
              child: Transform.translate(
                offset: Offset(0, (-(s - (i + 0.5))).clamp(-0.5, 0.5) * 90),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: 460,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _scenes[i].label,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            letterSpacing: 3,
                            fontWeight: FontWeight.w700,
                            color: AppColors.yellow,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          _scenes[i].title,
                          style: GoogleFonts.syne(
                            fontSize: wide ? 54 : 40,
                            fontWeight: FontWeight.w800,
                            height: 1.02,
                            color: AppColors.alabaster,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Container(width: 44, height: 3, color: AppColors.blue),
                        const SizedBox(height: 18),
                        Text(
                          _scenes[i].body,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 15,
                            height: 1.65,
                            color: AppColors.titanium,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _Stage extends StatelessWidget {
  const _Stage({required this.s});

  final double s;

  @override
  Widget build(BuildContext context) {
    final e0 = _ease(_seg(s, 0.0, 0.7));
    final m1 = _ease(_seg(s, 1.0, 1.6));
    final m2 = _ease(_seg(s, 2.0, 2.7));
    final ph = _ease(_seg(s, 1.0, 1.75));
    final ph2 = _ease(_seg(s, 2.0, 2.7));
    final content = _seg(s, 0.1, 0.95);
    final badge = Curves.easeOutBack.transform(_seg(s, 2.3, 2.75));
    final chips = _seg(s, 2.45, 2.9);

    final browser = Matrix4.identity()
      ..setEntry(3, 2, 0.0012)
      ..translateByDouble(-95 * m1 + 35 * m2, (1 - e0) * 50, 0, 1)
      ..rotateX((1 - e0) * 0.35)
      ..rotateY(_lerp(0.75, -0.16, e0) + 0.22 * m1 - 0.1 * m2)
      ..scaleByDouble(
        _lerp(0.55, 1.0, e0) * (1 - 0.22 * m1) * (1 + 0.05 * m2),
        _lerp(0.55, 1.0, e0) * (1 - 0.22 * m1) * (1 + 0.05 * m2),
        1,
        1,
      );

    final phone = Matrix4.identity()
      ..setEntry(3, 2, 0.0012)
      ..translateByDouble(125 - 18 * ph2, (1 - ph) * 320, 0, 1)
      ..rotateY(_lerp(0.55, 0.12, ph) - 0.06 * ph2)
      ..scaleByDouble(
        _lerp(0.8, 1.0, ph) * (1 + 0.04 * ph2),
        _lerp(0.8, 1.0, ph) * (1 + 0.04 * ph2),
        1,
        1,
      );

    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _RingsPainter(
              r: _seg(s, 2.0, 3.0),
              visible: _seg(s, 1.9, 2.3),
            ),
          ),
        ),
        Opacity(
          opacity: 0.35 + 0.65 * e0,
          child: Transform(
            alignment: Alignment.center,
            transform: browser,
            child: _BrowserMock(content: content, chart: _seg(s, 0.5, 1.5)),
          ),
        ),
        Opacity(
          opacity: ph,
          child: Transform(
            alignment: Alignment.center,
            transform: phone,
            child: _PhoneMock(content: _seg(s, 1.3, 2.0)),
          ),
        ),
        Positioned(
          top: 26,
          right: 50,
          child: Opacity(
            opacity: badge.clamp(0.0, 1.0),
            child: Transform.scale(
              scale: badge.clamp(0.0, 1.2),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: AppColors.yellow,
                  borderRadius: BorderRadius.circular(99),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.yellow.withValues(alpha: 0.4),
                      blurRadius: 24,
                    ),
                  ],
                ),
                child: Text(
                  '●  LIVE · DEPLOYED',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w800,
                    color: AppColors.obsidian,
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 14,
          child: Opacity(
            opacity: chips,
            child: Transform.translate(
              offset: Offset(0, (1 - chips) * 20),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final label in const ['AWS', 'CI / CD', 'App Store'])
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(
                          color: AppColors.blue.withValues(alpha: 0.7),
                        ),
                      ),
                      child: Text(
                        label,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 11,
                          letterSpacing: 1,
                          color: AppColors.alabaster,
                        ),
                      ),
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

class _BrowserMock extends StatelessWidget {
  const _BrowserMock({required this.content, required this.chart});

  final double content;
  final double chart;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 380,
      height: 250,
      decoration: BoxDecoration(
        color: const Color(0xFF12141A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.alabaster.withValues(alpha: 0.16)),
        boxShadow: [
          BoxShadow(
            color: AppColors.blue.withValues(alpha: 0.22),
            blurRadius: 40,
            offset: const Offset(0, 24),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Column(
          children: [
            Container(
              height: 30,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              color: AppColors.obsidian,
              child: Row(
                children: [
                  _dot(const Color(0xFFE57373)),
                  const SizedBox(width: 5),
                  _dot(AppColors.yellow),
                  const SizedBox(width: 5),
                  _dot(const Color(0xFF81C784)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      height: 16,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        'app.product.dev',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 8,
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  Container(
                    width: 54,
                    color: AppColors.obsidian.withValues(alpha: 0.7),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Column(
                      children: [
                        for (var i = 0; i < 4; i++)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: Opacity(
                              opacity: _seg(content, i * 0.12, 0.4 + i * 0.12),
                              child: Icon(
                                const [
                                  Icons.dashboard_outlined,
                                  Icons.people_outline,
                                  Icons.bar_chart_outlined,
                                  Icons.settings_outlined,
                                ][i],
                                size: 16,
                                color: i == 0
                                    ? AppColors.yellow
                                    : AppColors.muted,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 10,
                            width: 130 * content,
                            color: AppColors.yellow,
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 6,
                            width: 200 * content,
                            color: AppColors.alabaster.withValues(alpha: 0.2),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              for (var i = 0; i < 3; i++) ...[
                                if (i > 0) const SizedBox(width: 8),
                                Expanded(
                                  child: Opacity(
                                    opacity: _seg(
                                      content,
                                      0.25 + i * 0.15,
                                      0.6 + i * 0.15,
                                    ),
                                    child: Container(
                                      height: 56,
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: AppColors.obsidian,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color:
                                              (i == 1
                                                      ? AppColors.blue
                                                      : AppColors.yellow)
                                                  .withValues(alpha: 0.4),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            const [
                                              'Users',
                                              'Orders',
                                              'Uptime',
                                            ][i],
                                            style: GoogleFonts.plusJakartaSans(
                                              fontSize: 7,
                                              color: AppColors.muted,
                                            ),
                                          ),
                                          const Spacer(),
                                          Text(
                                            const ['8.4k', '1.2k', '99.9%'][i],
                                            style: GoogleFonts.syne(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                              color: i == 1
                                                  ? AppColors.blue
                                                  : AppColors.yellow,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 12),
                          Expanded(
                            child: CustomPaint(
                              size: Size.infinite,
                              painter: _ChartPainter(chart),
                            ),
                          ),
                        ],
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

  Widget _dot(Color color) => Container(
    width: 7,
    height: 7,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

class _PhoneMock extends StatelessWidget {
  const _PhoneMock({required this.content});

  final double content;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      height: 268,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.obsidian,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(
          color: AppColors.alabaster.withValues(alpha: 0.24),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.yellow.withValues(alpha: 0.16),
            blurRadius: 36,
            offset: const Offset(0, 22),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 38,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.alabaster.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(99),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Zyro App',
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.syne(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.alabaster,
                  ),
                ),
              ),
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.yellow, width: 1.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Opacity(
              opacity: content,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.blue.withValues(alpha: 0.45),
                      AppColors.yellow.withValues(alpha: 0.28),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Today',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 8,
                        color: AppColors.alabaster.withValues(alpha: 0.7),
                      ),
                    ),
                    const Spacer(),
                    for (final row in const ['Home', 'Explore', 'Profile'])
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(top: 5),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.obsidian.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          row,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 8,
                            fontWeight: FontWeight.w600,
                            color: row == 'Home'
                                ? AppColors.yellow
                                : AppColors.titanium,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Container(
            height: 28,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppColors.yellow,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'GET STARTED',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 8,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.6,
                color: AppColors.obsidian,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BackdropPainter extends CustomPainter {
  _BackdropPainter(this.p, this.s);

  final double p;
  final double s;

  @override
  void paint(Canvas canvas, Size size) {
    final c1 = Color.lerp(
      AppColors.blue,
      AppColors.yellow,
      _ease(_seg(s, 0.6, 1.4)),
    )!;
    final glow = Color.lerp(c1, AppColors.blue, _ease(_seg(s, 1.6, 2.4)))!;
    final center = Offset(
      size.width * (0.66 - 0.08 * math.sin(s * 1.4)),
      size.height * 0.5,
    );
    final shader = RadialGradient(
      colors: [glow.withValues(alpha: 0.3), Colors.transparent],
    ).createShader(Rect.fromCircle(center: center, radius: size.shortestSide));
    canvas.drawRect(Offset.zero & size, Paint()..shader = shader);

    // Grid that drifts with scroll — gives the "camera moving" feeling.
    final line = Paint()
      ..color = AppColors.alabaster.withValues(alpha: 0.045)
      ..strokeWidth = 1;
    const gap = 56.0;
    final shift = (p * size.height * 2.4) % gap;
    for (var y = -gap + shift; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), line);
    }
    for (var x = 0.0; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), line);
    }
  }

  @override
  bool shouldRepaint(covariant _BackdropPainter old) =>
      old.p != p || old.s != s;
}

class _ChartPainter extends CustomPainter {
  _ChartPainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    Path curve(double phase) {
      return Path()
        ..moveTo(0, size.height * (0.7 + phase))
        ..cubicTo(
          size.width * 0.25,
          size.height * (0.2 + phase),
          size.width * 0.45,
          size.height * (0.9 - phase),
          size.width * 0.7,
          size.height * (0.4 + phase),
        )
        ..cubicTo(
          size.width * 0.85,
          size.height * (0.15 + phase),
          size.width * 0.95,
          size.height * (0.35 - phase),
          size.width,
          size.height * (0.25 + phase),
        );
    }

    void draw(Path path, Paint paint) {
      for (final metric in path.computeMetrics()) {
        canvas.drawPath(metric.extractPath(0, metric.length * t), paint);
      }
    }

    draw(
      curve(0.06),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..color = AppColors.blue.withValues(alpha: 0.85),
    );
    draw(
      curve(0),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..color = AppColors.yellow,
    );
  }

  @override
  bool shouldRepaint(covariant _ChartPainter old) => old.t != t;
}

class _RingsPainter extends CustomPainter {
  _RingsPainter({required this.r, required this.visible});

  final double r;
  final double visible;

  @override
  void paint(Canvas canvas, Size size) {
    if (visible <= 0) return;
    final center = size.center(Offset.zero);
    for (var i = 0; i < 4; i++) {
      final radius = 90 + r * 190 + i * 46;
      final alpha = ((0.34 - i * 0.07) * visible * (1 - r * 0.5)).clamp(
        0.0,
        1.0,
      );
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = (i.isEven ? AppColors.yellow : AppColors.blue).withValues(
            alpha: alpha,
          ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _RingsPainter old) =>
      old.r != r || old.visible != visible;
}
