import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'demo_frames.dart';
import 'demo_photo.dart';

TextStyle _t(double size, Color color, [FontWeight w = FontWeight.w500]) =>
    GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: w,
      color: color,
      height: 1.2,
    );

TextStyle _h(double size, Color color) => GoogleFonts.syne(
  fontSize: size,
  fontWeight: FontWeight.w700,
  color: color,
  height: 1.1,
);

Widget _circle(IconData icon, Color bg, Color fg, {double size = 34}) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
    child: Icon(icon, size: size * 0.5, color: fg),
  );
}

// ===========================================================================
// Queue & Commerce app
// ===========================================================================

const _qInk = Color(0xFF1B1633);
const _qViolet = Color(0xFF5B3DF5);
const _qAmber = Color(0xFFFFB020);
const _qBg = Color(0xFFF7F5FF);
const _qSub = Color(0xFF8A86A3);

class QueueMobileDemo extends StatelessWidget {
  const QueueMobileDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const DemoPhones(
      background: _qBg,
      glow: _qViolet,
      labels: ['Live queue', 'Order', 'Pay'],
      screens: [_QueueScreen(), _OrderScreen(), _PayScreen()],
    );
  }
}

class _QueueScreen extends StatelessWidget {
  const _QueueScreen();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 24, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Good evening', style: _t(11, _qSub)),
                    const SizedBox(height: 2),
                    Text('Queue Now', style: _h(22, _qInk)),
                  ],
                ),
              ),
              _circle(Icons.notifications_none_rounded, Colors.white, _qInk),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [_qViolet, Color(0xFF8A6BFF)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('YOUR TOKEN', style: _t(10, Colors.white70, FontWeight.w700)),
                const SizedBox(height: 4),
                Text('A-24', style: _h(44, Colors.white)),
                const SizedBox(height: 10),
                Text('Brew & Co · Anna Nagar', style: _t(12, Colors.white)),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: const LinearProgressIndicator(
                    value: 0.62,
                    minHeight: 6,
                    backgroundColor: Color(0x44FFFFFF),
                    valueColor: AlwaysStoppedAnimation(_qAmber),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text('5 ahead of you', style: _t(11, Colors.white)),
                    const Spacer(),
                    Text('~12 min', style: _t(11, Colors.white, FontWeight.w700)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('Nearby queues', style: _t(13, _qInk, FontWeight.w700)),
          const SizedBox(height: 10),
          const Expanded(
            child: Column(
              children: [
                _ShopRow(
                  url: DemoStock.cafe,
                  icon: Icons.local_cafe_outlined,
                  name: 'Brew & Co',
                  wait: '12 min',
                  people: '5',
                ),
                _ShopRow(
                  url: DemoStock.bakery,
                  icon: Icons.bakery_dining_outlined,
                  name: 'Oven Story',
                  wait: '8 min',
                  people: '3',
                ),
                _ShopRow(
                  url: DemoStock.pharmacy,
                  icon: Icons.local_pharmacy_outlined,
                  name: 'City Pharmacy',
                  wait: '20 min',
                  people: '9',
                ),
                _ShopRow(
                  url: DemoStock.salon,
                  icon: Icons.content_cut_rounded,
                  name: 'Trim Studio',
                  wait: '35 min',
                  people: '6',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShopRow extends StatelessWidget {
  const _ShopRow({
    required this.url,
    required this.icon,
    required this.name,
    required this.wait,
    required this.people,
  });

  final String url;
  final IconData icon;
  final String name;
  final String wait;
  final String people;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 36,
              height: 36,
              child: DemoPhoto(
                url: url,
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                fallbackIcon: icon,
                fallbackColors: const [Color(0xFFEFEAFF), Color(0xFFC9B8FF)],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: _t(12, _qInk, FontWeight.w700)),
                  Text('$people waiting', style: _t(10, _qSub)),
                ],
              ),
            ),
            Text(wait, style: _t(11, _qViolet, FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}

class _OrderScreen extends StatelessWidget {
  const _OrderScreen();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 24, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _circle(Icons.arrow_back_ios_new_rounded, Colors.white, _qInk),
              const SizedBox(width: 12),
              Expanded(child: Text('Brew & Co', style: _h(20, _qInk))),
              _circle(Icons.search_rounded, Colors.white, _qInk),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 34,
            child: Row(
              children: [
                for (final (i, c) in ['Coffee', 'Tea', 'Snacks'].indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: i == 0 ? _qViolet : Colors.white,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: Text(
                        c,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: _t(12, i == 0 ? Colors.white : _qInk, FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Expanded(
            child: Column(
              children: [
                _MenuItem(
                  url: DemoStock.cappuccino,
                  icon: Icons.coffee_rounded,
                  name: 'Cappuccino',
                  note: 'Medium · oat milk',
                  price: '₹180',
                  qty: 1,
                ),
                _MenuItem(
                  url: DemoStock.coldBrew,
                  icon: Icons.coffee_maker_outlined,
                  name: 'Cold Brew',
                  note: 'Large · no sugar',
                  price: '₹210',
                  qty: 0,
                ),
                _MenuItem(
                  url: DemoStock.croissant,
                  icon: Icons.bakery_dining_rounded,
                  name: 'Butter Croissant',
                  note: 'Baked fresh',
                  price: '₹160',
                  qty: 1,
                ),
                _MenuItem(
                  url: DemoStock.cookie,
                  icon: Icons.cookie_outlined,
                  name: 'Choco Cookie',
                  note: '2 pieces',
                  price: '₹120',
                  qty: 0,
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Container(
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            decoration: BoxDecoration(
              color: _qInk,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                const Icon(Icons.shopping_bag_outlined, color: Colors.white, size: 18),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    '2 items',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _t(12, Colors.white70),
                  ),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    '₹340 · View cart',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.right,
                    style: _t(13, Colors.white, FontWeight.w700),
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

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.url,
    required this.icon,
    required this.name,
    required this.note,
    required this.price,
    required this.qty,
  });

  final String url;
  final IconData icon;
  final String name;
  final String note;
  final String price;
  final int qty;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: DemoPhoto(
                url: url,
                borderRadius: BorderRadius.circular(14),
                fallbackIcon: icon,
                fallbackColors: const [Color(0xFFFFE3A8), Color(0xFFFFB020)],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: _t(12, _qInk, FontWeight.w700)),
                  Text(note, maxLines: 1, overflow: TextOverflow.ellipsis, style: _t(10, _qSub)),
                  const SizedBox(height: 4),
                  Text(price, style: _t(12, _qViolet, FontWeight.w800)),
                ],
              ),
            ),
            if (qty == 0)
              _circle(Icons.add_rounded, _qViolet, Colors.white, size: 30)
            else
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _circle(Icons.remove_rounded, const Color(0xFFEFEAFF), _qViolet, size: 26),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text('$qty', style: _t(12, _qInk, FontWeight.w700)),
                  ),
                  _circle(Icons.add_rounded, _qViolet, Colors.white, size: 26),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _PayScreen extends StatelessWidget {
  const _PayScreen();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 24, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _circle(Icons.arrow_back_ios_new_rounded, Colors.white, _qInk),
              const SizedBox(width: 12),
              Text('Checkout', style: _h(20, _qInk)),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                _line('Cappuccino × 1', '₹180'),
                _line('Butter Croissant × 1', '₹160'),
                _line('Taxes', '₹17'),
                const Divider(height: 22),
                _line('Total', '₹357', bold: true),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('Pay with', style: _t(13, _qInk, FontWeight.w700)),
          const SizedBox(height: 10),
          const _PayOption(icon: Icons.qr_code_2_rounded, label: 'UPI', selected: true),
          const _PayOption(icon: Icons.credit_card_rounded, label: 'Card'),
          const _PayOption(icon: Icons.payments_outlined, label: 'Pay at counter'),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFEFEAFF),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Icon(Icons.notifications_active_outlined, size: 16, color: _qViolet),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "We'll notify you when your token is next.",
                    style: _t(10, _qInk),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: _qViolet,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text('Pay ₹357', style: _t(14, Colors.white, FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _line(String a, String b, {bool bold = false}) {
    final w = bold ? FontWeight.w800 : FontWeight.w500;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(child: Text(a, style: _t(12, _qInk, w))),
          Text(b, style: _t(12, _qInk, w)),
        ],
      ),
    );
  }
}

class _PayOption extends StatelessWidget {
  const _PayOption({required this.icon, required this.label, this.selected = false});

  final IconData icon;
  final String label;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: selected ? _qViolet : Colors.transparent, width: 1.6),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: _qInk),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: _t(13, _qInk, FontWeight.w600))),
          Icon(
            selected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
            size: 20,
            color: selected ? _qViolet : _qSub,
          ),
        ],
      ),
    );
  }
}

// ===========================================================================
// Fitness app
// ===========================================================================

const _fBg = Color(0xFF0E0F12);
const _fCard = Color(0xFF1A1C21);
const _fLime = Color(0xFFC6F432);
const _fSub = Color(0xFF8C919C);

class FitnessMobileDemo extends StatelessWidget {
  const FitnessMobileDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const DemoPhones(
      background: _fBg,
      glow: _fLime,
      labels: ['Today', 'Workout', 'Progress'],
      screens: [_FitToday(), _FitWorkout(), _FitProgress()],
    );
  }
}

class _FitToday extends StatelessWidget {
  const _FitToday();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 26, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Monday, 7 Dec', style: _t(11, _fSub)),
                    const SizedBox(height: 2),
                    Text('Hey, Arjun', style: _h(22, Colors.white)),
                  ],
                ),
              ),
              const SizedBox(
                width: 40,
                height: 40,
                child: DemoPhoto(
                  url: DemoStock.runner,
                  borderRadius: BorderRadius.all(Radius.circular(20)),
                  fallbackIcon: Icons.local_fire_department_rounded,
                  fallbackColors: [Color(0xFF2A2D34), Color(0xFF1A1C21)],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            flex: 5,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: _fCard,
                borderRadius: BorderRadius.circular(26),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(26),
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: CustomPaint(painter: _RingPainter()),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('7,430', style: _h(30, Colors.white)),
                      const SizedBox(height: 2),
                      Text('of 10,000 steps', style: _t(11, _fSub)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const SizedBox(
            height: 92,
            child: Row(
              children: [
                Expanded(child: _FitStat(icon: Icons.local_fire_department_outlined, value: '520', label: 'kcal')),
                SizedBox(width: 10),
                Expanded(child: _FitStat(icon: Icons.favorite_border_rounded, value: '72', label: 'bpm')),
                SizedBox(width: 10),
                Expanded(child: _FitStat(icon: Icons.bedtime_outlined, value: '7.5', label: 'hrs sleep')),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: _fLime,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                const Icon(Icons.play_arrow_rounded, color: _fBg),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Start today’s workout',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: _t(13, _fBg, FontWeight.w800),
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

class _FitStat extends StatelessWidget {
  const _FitStat({required this.icon, required this.value, required this.label});

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: _fCard,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: _fLime),
          const Spacer(),
          Text(value, style: _h(18, Colors.white)),
          Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: _t(9, _fSub)),
        ],
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter();

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    final c = size.center(Offset.zero);
    final r = size.shortestSide / 2 - 8;
    final rect = Rect.fromCircle(center: c, radius: r);
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..color = const Color(0xFF2A2D34);
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..color = _fLime;
    canvas.drawCircle(c, r, track);
    canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * 0.74, false, arc);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _FitWorkout extends StatelessWidget {
  const _FitWorkout();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 26, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _circle(Icons.arrow_back_ios_new_rounded, _fCard, Colors.white),
              const Spacer(),
              _circle(Icons.bookmark_border_rounded, _fCard, Colors.white),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(26),
            child: SizedBox(
              height: 150,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const DemoPhoto(
                    url: DemoStock.workout,
                    fallbackColors: [Color(0xFF2A3A0A), Color(0xFF6C8F10)],
                    fallbackIcon: Icons.fitness_center_rounded,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          Colors.black.withValues(alpha: 0.72),
                          Colors.black.withValues(alpha: 0.2),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('UPPER BODY', style: _t(10, _fLime, FontWeight.w800)),
                        const SizedBox(height: 6),
                        Text('Push Day\nStrength', style: _h(24, Colors.white)),
                        const Spacer(),
                        Text('45 min · 6 exercises · 420 kcal', style: _t(11, Colors.white70)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text('Exercises', style: _t(13, Colors.white, FontWeight.w700)),
          const SizedBox(height: 10),
          const Expanded(
            child: Column(
              children: [
                _ExerciseRow(name: 'Bench Press', sets: '4 × 8', done: true),
                _ExerciseRow(name: 'Shoulder Press', sets: '3 × 10', done: true),
                _ExerciseRow(name: 'Incline Dumbbell', sets: '3 × 12', done: false),
                _ExerciseRow(name: 'Triceps Dips', sets: '3 × 12', done: false),
              ],
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton(
              onPressed: () {},
              style: FilledButton.styleFrom(
                backgroundColor: _fLime,
                foregroundColor: _fBg,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text('Resume workout', style: _t(13, _fBg, FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExerciseRow extends StatelessWidget {
  const _ExerciseRow({required this.name, required this.sets, required this.done});

  final String name;
  final String sets;
  final bool done;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: _fCard,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Icon(
              done ? Icons.check_circle_rounded : Icons.circle_outlined,
              size: 20,
              color: done ? _fLime : _fSub,
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: _t(12, Colors.white, FontWeight.w600))),
            Text(sets, style: _t(11, _fSub)),
          ],
        ),
      ),
    );
  }
}

class _FitProgress extends StatelessWidget {
  const _FitProgress();

  @override
  Widget build(BuildContext context) {
    const bars = [0.45, 0.7, 0.55, 0.9, 0.35, 0.8, 0.62];
    const days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 26, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Progress', style: _h(24, Colors.white)),
          const SizedBox(height: 4),
          Text('This week', style: _t(11, _fSub)),
          const SizedBox(height: 16),
          Expanded(
            flex: 4,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _fCard,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text('3h 48m', style: _h(20, Colors.white)),
                      const SizedBox(width: 8),
                      Text('+12%', style: _t(11, _fLime, FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        for (var i = 0; i < bars.length; i++) ...[
                          if (i > 0) const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              children: [
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.bottomCenter,
                                    child: FractionallySizedBox(
                                      heightFactor: bars[i],
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          color: i == 3 ? _fLime : const Color(0xFF353942),
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: const SizedBox.expand(),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(days[i], style: _t(10, _fSub)),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text('Goals', style: _t(13, Colors.white, FontWeight.w700)),
          const SizedBox(height: 10),
          const Expanded(
            flex: 3,
            child: Column(
              children: [
                _GoalRow(label: 'Weekly workouts', value: 0.8, text: '4 / 5'),
                _GoalRow(label: 'Daily steps', value: 0.74, text: '7.4k'),
                _GoalRow(label: 'Water intake', value: 0.5, text: '1.5 L'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GoalRow extends StatelessWidget {
  const _GoalRow({required this.label, required this.value, required this.text});

  final String label;
  final double value;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: _fCard,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Expanded(child: Text(label, style: _t(11, Colors.white, FontWeight.w600))),
                Text(text, style: _t(11, _fLime, FontWeight.w700)),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 5,
                backgroundColor: const Color(0xFF2A2D34),
                valueColor: const AlwaysStoppedAnimation(_fLime),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
