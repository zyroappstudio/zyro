import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'demo_frames.dart';
import 'demo_photo.dart';

/// Demo-only doctor booking mock-up (find doctor / profile / video call).
/// Stock portraits are loaded from Unsplash for illustration only.
class ClinicMobileDemo extends StatelessWidget {
  const ClinicMobileDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const DemoPhones(
      background: _paper,
      glow: _navy,
      labels: ['Find a doctor', 'Book session', 'Video consult'],
      screens: [
        _FindDoctorScreen(),
        _DoctorProfileScreen(),
        _VideoCallScreen(),
      ],
    );
  }
}

const _navy = Color(0xFF0B3A52);
const _ink = Color(0xFF14232C);
const _sub = Color(0xFF7C8A93);
const _mint = Color(0xFFBFE6EC);
const _paper = Color(0xFFF6F9FA);

const _skyGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFF9CB9C7), Color(0xFF6E96AB)],
);

TextStyle _t(
  double size, {
  FontWeight weight = FontWeight.w500,
  Color color = _ink,
}) => GoogleFonts.plusJakartaSans(
  fontSize: size,
  fontWeight: weight,
  color: color,
  height: 1.2,
);

class _RoundBtn extends StatelessWidget {
  const _RoundBtn({
    required this.icon,
    this.size = 34,
    this.bg = Colors.white,
    this.fg = _ink,
    this.iconSize = 16,
  });

  final IconData icon;
  final double size;
  final Color bg;
  final Color fg;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      child: Icon(icon, size: iconSize, color: fg),
    );
  }
}

// ---------------------------------------------------------------------------
// Screen 1 — Find a doctor
// ---------------------------------------------------------------------------

class _FindDoctorScreen extends StatelessWidget {
  const _FindDoctorScreen();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 22, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'CliniQ',
                style: GoogleFonts.syne(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: _navy,
                ),
              ),
              const Spacer(),
              const _RoundBtn(icon: Icons.search_rounded, bg: Color(0xFFEAF1F4)),
              const SizedBox(width: 8),
              const _RoundBtn(
                icon: Icons.notifications_none_rounded,
                bg: Color(0xFFEAF1F4),
              ),
              const SizedBox(width: 8),
              const SizedBox(
                width: 34,
                height: 34,
                child: DemoPhoto(
                  url: DemoStock.avatar,
                  borderRadius: BorderRadius.all(Radius.circular(17)),
                  fallbackIcon: Icons.person_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const SizedBox(
            height: 196,
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: _DoctorCard(
                    name: 'Dr. Sarah Johnson',
                    role: 'Pediatric Specialist',
                    url: DemoStock.doctorWoman,
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  flex: 2,
                  child: _DoctorCard(
                    name: 'Dr. Ching Ming',
                    role: 'Cardiologist',
                    url: DemoStock.doctorMan,
                    compact: true,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  "Let's find\nyour doctor",
                  style: GoogleFonts.syne(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: _ink,
                    height: 1.15,
                  ),
                ),
              ),
              const _RoundBtn(
                icon: Icons.search_rounded,
                bg: Colors.white,
                size: 38,
                iconSize: 18,
              ),
              const SizedBox(width: 8),
              const _RoundBtn(
                icon: Icons.tune_rounded,
                bg: Colors.white,
                size: 38,
                iconSize: 18,
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Expanded(
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: _CategoryCard(
                          label: 'General Visits',
                          price: '~\$89',
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _CategoryCard(
                          label: 'Specialist Visits',
                          price: '~\$289',
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: _CategoryCard(
                          label: 'Medical Tests',
                          price: '~\$179',
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: _CategoryCard(
                          label: 'Therapeutic',
                          price: '~\$55',
                          dark: true,
                        ),
                      ),
                    ],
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

class _DoctorCard extends StatelessWidget {
  const _DoctorCard({
    required this.name,
    required this.role,
    required this.url,
    this.compact = false,
  });

  final String name;
  final String role;
  final String url;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: DemoPhoto(
            url: url,
            borderRadius: BorderRadius.circular(22),
            fallbackIcon: Icons.person_rounded,
            fallbackColors: const [Color(0xFFA9C4D1), Color(0xFF6E96AB)],
          ),
        ),
        Positioned(
          left: 8,
          right: 8,
          bottom: 8,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: _t(10, weight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        role,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: _t(8, color: _sub),
                      ),
                    ],
                  ),
                ),
                if (!compact)
                  const _RoundBtn(
                    icon: Icons.north_east_rounded,
                    bg: _navy,
                    fg: Colors.white,
                    size: 24,
                    iconSize: 13,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.label,
    required this.price,
    this.dark = false,
  });

  final String label;
  final String price;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: dark ? _navy : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: _navy.withValues(alpha: 0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: _t(
              12,
              weight: FontWeight.w600,
              color: dark ? Colors.white : _ink,
            ),
          ),
          const Spacer(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      price,
                      style: _t(
                        13,
                        weight: FontWeight.w700,
                        color: dark ? Colors.white : _ink,
                      ),
                    ),
                    Text(
                      'Per session',
                      style: _t(8, color: dark ? Colors.white70 : _sub),
                    ),
                  ],
                ),
              ),
              _RoundBtn(
                icon: Icons.north_east_rounded,
                bg: dark ? _mint : const Color(0xFFEAF1F4),
                fg: dark ? _navy : _ink,
                size: 26,
                iconSize: 14,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Screen 2 — Doctor profile + booking
// ---------------------------------------------------------------------------

class _DoctorProfileScreen extends StatelessWidget {
  const _DoctorProfileScreen();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: DemoPhoto(
            url: DemoStock.doctorWoman,
            fallbackColors: [Color(0xFF9CB9C7), Color(0xFF6E96AB)],
            fallbackIcon: Icons.person_rounded,
          ),
        ),
        // Soft wash so text stays readable over the portrait.
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  _skyGradient.colors.first.withValues(alpha: 0.55),
                  _skyGradient.colors.last.withValues(alpha: 0.92),
                  const Color(0xFFF6F9FA),
                ],
                stops: const [0, 0.42, 0.72],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 20, 14, 14),
          child: Column(
            children: [
              const Row(
                children: [
                  _RoundBtn(
                    icon: Icons.arrow_back_ios_new_rounded,
                    size: 32,
                    iconSize: 13,
                  ),
                  Spacer(),
                  _RoundBtn(
                    icon: Icons.favorite_border_rounded,
                    size: 32,
                    iconSize: 15,
                  ),
                ],
              ),
              SizedBox(
                height: 150,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.35),
                              borderRadius: BorderRadius.circular(99),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.star_rounded,
                                  size: 12,
                                  color: Colors.white,
                                ),
                                const SizedBox(width: 3),
                                Text(
                                  '4.6',
                                  style: _t(
                                    10,
                                    weight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Sarah\nJohnson',
                            style: GoogleFonts.syne(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'MBBS, MD',
                            style: _t(
                              10,
                              weight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Pediatric Specialist',
                            style: _t(9, color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 120),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Container(
                    height: 38,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: _mint,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.info_outline_rounded,
                          size: 14,
                          color: _navy,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Details',
                          style: _t(11, weight: FontWeight.w600, color: _navy),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const _RoundBtn(icon: Icons.call_outlined, size: 38),
                  const SizedBox(width: 8),
                  const _RoundBtn(icon: Icons.videocam_outlined, size: 38),
                  const SizedBox(width: 8),
                  const _RoundBtn(
                    icon: Icons.chat_bubble_outline_rounded,
                    size: 38,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: _Stat(
                        icon: Icons.work_outline_rounded,
                        value: '8 Years',
                        label: 'Experience',
                      ),
                    ),
                    Expanded(
                      child: _Stat(
                        icon: Icons.groups_2_outlined,
                        value: '3.5k +',
                        label: 'Patients',
                      ),
                    ),
                    Expanded(
                      child: _Stat(
                        icon: Icons.star_outline_rounded,
                        value: '2.8k +',
                        label: 'Reviews',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const Expanded(child: _BookingCard()),
            ],
          ),
        ),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.value, required this.label});

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 14, color: _navy),
        const SizedBox(width: 4),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _t(10, weight: FontWeight.w700),
              ),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _t(8, color: _sub),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard();

  @override
  Widget build(BuildContext context) {
    const days = [
      ('22', 'Friday'),
      ('23', 'Saturday'),
      ('24', 'Sunday'),
      ('25', 'Monday'),
    ];
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text('Select Date', style: _t(10, color: _sub)),
              const Spacer(),
              Text('January', style: _t(10, weight: FontWeight.w600)),
              const Icon(Icons.chevron_right_rounded, size: 14),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var i = 0; i < days.length; i++) ...[
                if (i > 0) const SizedBox(width: 6),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: BoxDecoration(
                      color: i == 2 ? _mint : _paper,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Text(
                          days[i].$1,
                          style: _t(13, weight: FontWeight.w700),
                        ),
                        Text(
                          days[i].$2,
                          maxLines: 1,
                          overflow: TextOverflow.clip,
                          style: _t(7, color: _sub),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Text('Select Time', style: _t(10, color: _sub)),
          const SizedBox(height: 6),
          const SizedBox(
            height: 40,
            width: double.infinity,
            child: CustomPaint(painter: _TimeRulerPainter()),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: 40,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: _navy,
                foregroundColor: Colors.white,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              child: Text(
                'Book Session',
                style: _t(12, weight: FontWeight.w700, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimeRulerPainter extends CustomPainter {
  const _TimeRulerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    const ticks = 41;
    final step = size.width / (ticks - 1);
    final base = size.height - 14;
    final tick = Paint()
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round
      ..color = const Color(0xFFB9C6CC);
    final active = Paint()
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..color = _navy;
    for (var i = 0; i < ticks; i++) {
      final isMajor = i % 5 == 0;
      final h = isMajor ? 14.0 : 8.0;
      final x = i * step;
      final selected = i >= 14 && i <= 20;
      canvas.drawLine(
        Offset(x, base),
        Offset(x, base - (selected ? h + 6 : h)),
        selected ? active : tick,
      );
    }
    final bar = RRect.fromRectAndRadius(
      Rect.fromLTWH(14 * step, 0, 6 * step, 5),
      const Radius.circular(3),
    );
    canvas.drawRRect(bar, Paint()..color = _mint);
    final labels = ['7:30', '8:00', '8:30', '9:00'];
    for (var i = 0; i < labels.length; i++) {
      final tp = TextPainter(
        text: TextSpan(text: labels[i], style: _t(8, color: _sub)),
        textDirection: TextDirection.ltr,
      )..layout();
      final x = (i * 10) * step;
      tp.paint(
        canvas,
        Offset(
          (x - tp.width / 2).clamp(0.0, size.width - tp.width),
          size.height - tp.height,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ---------------------------------------------------------------------------
// Screen 3 — Video call
// ---------------------------------------------------------------------------

class _VideoCallScreen extends StatelessWidget {
  const _VideoCallScreen();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: DemoPhoto(
            url: DemoStock.doctorWoman,
            fallbackColors: [Color(0xFF9CB9C7), Color(0xFF5F8AA1)],
            fallbackIcon: Icons.person_rounded,
          ),
        ),
        Positioned(
          left: 18,
          top: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Dr. Sarah',
                    style: GoogleFonts.syne(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.graphic_eq_rounded,
                    size: 16,
                    color: Colors.white70,
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text('10:54 minutes', style: _t(10, color: Colors.white70)),
            ],
          ),
        ),
        const Positioned(
          left: 14,
          bottom: 92,
          child: Row(
            children: [
              _CallTile(url: DemoStock.patient),
              SizedBox(width: 10),
              _CallTile(url: DemoStock.avatar),
            ],
          ),
        ),
        Positioned(
          left: 14,
          right: 14,
          bottom: 18,
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(99),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _RoundBtn(icon: Icons.mic_off_rounded, size: 46, iconSize: 20),
                _RoundBtn(
                  icon: Icons.videocam_rounded,
                  size: 46,
                  iconSize: 20,
                  bg: Color(0x66FFFFFF),
                  fg: Colors.white,
                ),
                _RoundBtn(
                  icon: Icons.volume_up_rounded,
                  size: 46,
                  iconSize: 20,
                  bg: Color(0x66FFFFFF),
                  fg: Colors.white,
                ),
                _RoundBtn(
                  icon: Icons.call_end_rounded,
                  size: 46,
                  iconSize: 20,
                  bg: Color(0xFFE5484D),
                  fg: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CallTile extends StatelessWidget {
  const _CallTile({required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72,
      height: 84,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.7),
          width: 2,
        ),
      ),
      child: DemoPhoto(
        url: url,
        borderRadius: BorderRadius.circular(14),
        fallbackIcon: Icons.person_rounded,
      ),
    );
  }
}
