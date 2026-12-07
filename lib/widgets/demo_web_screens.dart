import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import 'demo_frames.dart';
import 'demo_photo.dart';

TextStyle _t(double size, Color color, [FontWeight w = FontWeight.w500]) =>
    GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: w,
      color: color,
      height: 1.25,
    );

TextStyle _h(double size, Color color) => GoogleFonts.syne(
  fontSize: size,
  fontWeight: FontWeight.w700,
  color: color,
  height: 1.1,
);

Widget _stack(List<(String, Widget)> items) {
  return ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: DemoBrowser.maxWidth),
    child: Column(
      children: [
        for (final (i, it) in items.indexed) ...[
          if (i > 0) const SizedBox(height: 40),
          DemoCaption(it.$1),
          const SizedBox(height: 14),
          it.$2,
        ],
      ],
    ),
  );
}

// ===========================================================================
// Studio website
// ===========================================================================

class StudioSiteDemo extends StatelessWidget {
  const StudioSiteDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return _stack([
      (
        '01 — HOME',
        const DemoBrowser(
          url: 'zyroappstudio.dev',
          background: AppColors.obsidian,
          child: _StudioHome(),
        ),
      ),
      (
        '02 — SERVICES',
        const DemoBrowser(
          url: 'zyroappstudio.dev / services',
          background: AppColors.obsidian,
          child: _StudioServices(),
        ),
      ),
    ]);
  }
}

class _NavBar extends StatelessWidget {
  const _NavBar({required this.logo, required this.links, required this.cta, required this.fg, required this.accent, required this.onAccent});

  final String logo;
  final List<String> links;
  final String cta;
  final Color fg;
  final Color accent;
  final Color onAccent;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(logo, style: _h(16, fg)),
        const SizedBox(width: 12),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            reverse: true,
            child: Row(
              children: [
                for (final l in links) ...[
                  Text(l, style: _t(11, fg.withValues(alpha: 0.7))),
                  const SizedBox(width: 18),
                ],
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(cta, style: _t(11, onAccent, FontWeight.w800)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StudioHome extends StatelessWidget {
  const _StudioHome();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const _NavBar(
            logo: 'ZYRO',
            links: ['Services', 'Work', 'About'],
            cta: 'Start a Project',
            fg: AppColors.alabaster,
            accent: AppColors.yellow,
            onAccent: AppColors.obsidian,
          ),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 6,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('DIGITAL DEVELOPMENT STUDIO', style: _t(10, AppColors.yellow, FontWeight.w800)),
                      const SizedBox(height: 12),
                      Text('We build digital\nexperiences that\nmove business.', style: _h(32, AppColors.alabaster)),
                      const SizedBox(height: 14),
                      Text(
                        'Websites, mobile apps and custom software — from idea to release.',
                        style: _t(12, AppColors.titanium),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                              decoration: BoxDecoration(color: AppColors.yellow, borderRadius: BorderRadius.circular(99)),
                              child: Text(
                                'Start a Project',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: _t(12, AppColors.obsidian, FontWeight.w800),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(99),
                                border: Border.all(color: AppColors.line),
                              ),
                              child: Text(
                                'View Work',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                                style: _t(12, AppColors.alabaster, FontWeight.w700),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 4,
                  child: Center(
                    child: AspectRatio(
                      aspectRatio: 0.85,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(28),
                        child: const Stack(
                          fit: StackFit.expand,
                          children: [
                            DemoPhoto(
                              url: DemoStock.workspace,
                              fallbackColors: [Color(0xFF2F7BFF), Color(0xFFFFD60A)],
                              fallbackIcon: Icons.bolt_rounded,
                            ),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Color(0x662F7BFF),
                                    Color(0x44FFD60A),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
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

class _StudioServices extends StatelessWidget {
  const _StudioServices();

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.language_rounded, 'Websites'),
      (Icons.smartphone_rounded, 'Mobile Apps'),
      (Icons.shopping_bag_outlined, 'E-commerce'),
      (Icons.draw_outlined, 'UI/UX Design'),
      (Icons.terminal_rounded, 'Custom Software'),
      (Icons.hub_outlined, 'API Integration'),
    ];
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _NavBar(
            logo: 'ZYRO',
            links: ['Services', 'Work', 'About'],
            cta: 'Start a Project',
            fg: AppColors.alabaster,
            accent: AppColors.yellow,
            onAccent: AppColors.obsidian,
          ),
          const SizedBox(height: 20),
          Text('SERVICES', style: _t(10, AppColors.yellow, FontWeight.w800)),
          const SizedBox(height: 6),
          Text('Everything to ship your product.', style: _h(24, AppColors.alabaster)),
          const SizedBox(height: 18),
          Expanded(
            child: Column(
              children: [
                for (var r = 0; r < 2; r++) ...[
                  if (r > 0) const SizedBox(height: 12),
                  Expanded(
                    child: Row(
                      children: [
                        for (var c = 0; c < 3; c++) ...[
                          if (c > 0) const SizedBox(width: 12),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppColors.surface,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: (r * 3 + c) == 1
                                      ? AppColors.yellow.withValues(alpha: 0.5)
                                      : AppColors.line,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(items[r * 3 + c].$1, color: AppColors.yellow, size: 22),
                                  const Spacer(),
                                  Text(
                                    items[r * 3 + c].$2,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: _t(13, AppColors.alabaster, FontWeight.w700),
                                  ),
                                  const SizedBox(height: 4),
                                  Text('Learn more →', style: _t(10, AppColors.muted)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===========================================================================
// Operations dashboard
// ===========================================================================

class DashboardDemo extends StatelessWidget {
  const DashboardDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return _stack([
      (
        '01 — ANALYTICS',
        const DemoBrowser(
          url: 'ops.example.dev / analytics',
          child: _DashShell(active: 0, child: _DashAnalytics()),
        ),
      ),
      (
        '02 — ORDERS',
        const DemoBrowser(
          url: 'ops.example.dev / orders',
          child: _DashShell(active: 1, child: _DashOrders()),
        ),
      ),
    ]);
  }
}

class _DashShell extends StatelessWidget {
  const _DashShell({required this.active, required this.child});

  final int active;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    const icons = [
      Icons.dashboard_outlined,
      Icons.receipt_long_outlined,
      Icons.people_outline,
      Icons.settings_outlined,
    ];
    return Row(
      children: [
        Container(
          width: 64,
          color: AppColors.obsidian,
          padding: const EdgeInsets.symmetric(vertical: 18),
          child: Column(
            children: [
              for (final (i, ic) in icons.indexed)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Icon(ic, size: 22, color: i == active ? AppColors.yellow : AppColors.muted),
                ),
            ],
          ),
        ),
        Expanded(child: Padding(padding: const EdgeInsets.all(22), child: child)),
      ],
    );
  }
}

class _DashAnalytics extends StatelessWidget {
  const _DashAnalytics();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Operations Dashboard', style: _h(24, AppColors.alabaster)),
        const SizedBox(height: 4),
        Text('Last 30 days', style: _t(12, AppColors.titanium)),
        const SizedBox(height: 18),
        const Row(
          children: [
            Expanded(child: _Metric('Users', '8,420', '+6.2%')),
            SizedBox(width: 12),
            Expanded(child: _Metric('Sessions', '21,304', '+3.1%')),
            SizedBox(width: 12),
            Expanded(child: _Metric('Conversion', '4.8%', '+0.4%')),
          ],
        ),
        const SizedBox(height: 14),
        Expanded(
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.obsidian.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.blue.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Traffic overview', style: _t(12, AppColors.titanium)),
                const SizedBox(height: 12),
                const Expanded(child: CustomPaint(painter: _ChartPainter())),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric(this.label, this.value, this.delta);

  final String label;
  final String value;
  final String delta;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.obsidian.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: _t(11, AppColors.muted)),
          const SizedBox(height: 4),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Flexible(child: Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: _h(22, AppColors.yellow))),
              const SizedBox(width: 6),
              Text(delta, style: _t(10, const Color(0xFF81C784), FontWeight.w700)),
            ],
          ),
        ],
      ),
    );
  }
}

class _DashOrders extends StatelessWidget {
  const _DashOrders();

  @override
  Widget build(BuildContext context) {
    const rows = [
      ('#1042', 'Meera K.', '₹4,200', 'Paid'),
      ('#1041', 'Rahul S.', '₹1,860', 'Pending'),
      ('#1040', 'Anita R.', '₹7,450', 'Paid'),
      ('#1039', 'Vikram P.', '₹980', 'Refunded'),
      ('#1038', 'Divya M.', '₹2,300', 'Paid'),
    ];
    Color statusColor(String s) => switch (s) {
      'Paid' => const Color(0xFF81C784),
      'Pending' => AppColors.yellow,
      _ => const Color(0xFFE57373),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text('Orders', style: _h(24, AppColors.alabaster))),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(color: AppColors.yellow, borderRadius: BorderRadius.circular(8)),
              child: Text('+ New order', style: _t(11, AppColors.obsidian, FontWeight.w800)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.obsidian.withValues(alpha: 0.55),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.line),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      for (final (i, h) in ['ORDER', 'CUSTOMER', 'AMOUNT', 'STATUS'].indexed)
                        Expanded(
                          flex: i == 3 ? 2 : 3,
                          child: Text(h, style: _t(10, AppColors.muted, FontWeight.w800)),
                        ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: AppColors.line),
                for (final r in rows)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(flex: 3, child: Text(r.$1, style: _t(12, AppColors.alabaster, FontWeight.w700))),
                          Expanded(flex: 3, child: Text(r.$2, maxLines: 1, overflow: TextOverflow.ellipsis, style: _t(12, AppColors.titanium))),
                          Expanded(flex: 3, child: Text(r.$3, style: _t(12, AppColors.alabaster))),
                          Expanded(
                            flex: 2,
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: statusColor(r.$4).withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(99),
                                ),
                                child: Text(r.$4, style: _t(10, statusColor(r.$4), FontWeight.w700)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ChartPainter extends CustomPainter {
  const _ChartPainter();

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;
    final yellow = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = AppColors.yellow;
    final blue = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..color = AppColors.blue.withValues(alpha: 0.8);

    Path curve(double phase) {
      final path = Path()..moveTo(0, size.height * (0.65 + phase));
      path.cubicTo(
        size.width * 0.25, size.height * (0.2 + phase),
        size.width * 0.5, size.height * (0.85 - phase),
        size.width * 0.75, size.height * (0.35 + phase),
      );
      path.cubicTo(
        size.width * 0.88, size.height * (0.15 + phase),
        size.width * 0.95, size.height * (0.4 - phase),
        size.width, size.height * (0.3 + phase),
      );
      return path;
    }

    canvas.drawPath(curve(0.05), blue);
    canvas.drawPath(curve(0), yellow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ===========================================================================
// E-commerce storefront
// ===========================================================================

const _sInk = Color(0xFF1C1C1E);
const _sSub = Color(0xFF8A8A8E);
const _sBg = Color(0xFFFAF8F5);
const _sAccent = Color(0xFFE4572E);

class StorefrontDemo extends StatelessWidget {
  const StorefrontDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return _stack([
      (
        '01 — CATALOGUE',
        const DemoBrowser(
          url: 'atelier-store.example / shop',
          background: _sBg,
          light: true,
          child: _StoreShop(),
        ),
      ),
      (
        '02 — CART & CHECKOUT',
        const DemoBrowser(
          url: 'atelier-store.example / cart',
          background: _sBg,
          light: true,
          child: _StoreCart(),
        ),
      ),
    ]);
  }
}

class _StoreNav extends StatelessWidget {
  const _StoreNav();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text('Atelier', style: _h(18, _sInk)),
        const SizedBox(width: 24),
        Text('New', style: _t(11, _sInk, FontWeight.w700)),
        const SizedBox(width: 14),
        Text('Women', style: _t(11, _sSub)),
        const SizedBox(width: 14),
        Text('Men', style: _t(11, _sSub)),
        const SizedBox(width: 14),
        Text('Sale', style: _t(11, _sAccent, FontWeight.w700)),
        const Spacer(),
        Container(
          width: 150,
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(99)),
          child: Row(
            children: [
              const Icon(Icons.search_rounded, size: 14, color: _sSub),
              const SizedBox(width: 6),
              Text('Search', style: _t(11, _sSub)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.shopping_bag_outlined, size: 22, color: _sInk),
            Positioned(
              right: -6,
              top: -6,
              child: Container(
                width: 14,
                height: 14,
                alignment: Alignment.center,
                decoration: const BoxDecoration(color: _sAccent, shape: BoxShape.circle),
                child: Text('2', style: _t(8, Colors.white, FontWeight.w800)),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StoreShop extends StatelessWidget {
  const _StoreShop();

  @override
  Widget build(BuildContext context) {
    const items = [
      (DemoStock.linenShirt, Icons.checkroom_rounded, 'Linen Shirt', '₹2,490', Color(0xFFF3D9C4)),
      (DemoStock.watch, Icons.watch_outlined, 'Classic Watch', '₹5,990', Color(0xFFD5E2EC)),
      (DemoStock.backpack, Icons.backpack_outlined, 'Canvas Backpack', '₹3,290', Color(0xFFDCE8D2)),
      (DemoStock.earbuds, Icons.sports_esports_outlined, 'Earbuds Pro', '₹4,490', Color(0xFFE8D8EE)),
    ];
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _StoreNav(),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 84,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const DemoPhoto(
                    url: DemoStock.fashionHero,
                    fallbackColors: [Color(0xFF1C1C1E), Color(0xFF3A3A3C)],
                    fallbackIcon: Icons.storefront_outlined,
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.45),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Winter Sale', style: _h(20, Colors.white)),
                              const SizedBox(height: 4),
                              Text('Up to 40% off selected styles', style: _t(11, Colors.white70)),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                          decoration: BoxDecoration(color: _sAccent, borderRadius: BorderRadius.circular(99)),
                          child: Text('Shop now', style: _t(11, Colors.white, FontWeight.w800)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text('Popular right now', style: _t(13, _sInk, FontWeight.w800)),
          const SizedBox(height: 10),
          Expanded(
            child: Row(
              children: [
                for (final (i, it) in items.indexed) ...[
                  if (i > 0) const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: DemoPhoto(
                            url: it.$1,
                            borderRadius: BorderRadius.circular(14),
                            fallbackIcon: it.$2,
                            fallbackColors: [it.$5, it.$5.withValues(alpha: 0.7)],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(it.$3, maxLines: 1, overflow: TextOverflow.ellipsis, style: _t(11, _sInk, FontWeight.w700)),
                        const SizedBox(height: 2),
                        Text(it.$4, style: _t(11, _sSub)),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StoreCart extends StatelessWidget {
  const _StoreCart();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _StoreNav(),
          const SizedBox(height: 16),
          Text('Your cart', style: _h(22, _sInk)),
          const SizedBox(height: 14),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 6,
                  child: Column(
                    children: const [
                      _CartRow(
                        url: DemoStock.linenShirt,
                        icon: Icons.checkroom_rounded,
                        name: 'Linen Shirt',
                        note: 'Size M · Sand',
                        price: '₹2,490',
                        color: Color(0xFFF3D9C4),
                      ),
                      SizedBox(height: 10),
                      _CartRow(
                        url: DemoStock.watch,
                        icon: Icons.watch_outlined,
                        name: 'Classic Watch',
                        note: 'Steel · 40mm',
                        price: '₹5,990',
                        color: Color(0xFFD5E2EC),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  flex: 4,
                  child: Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Order summary', style: _t(12, _sInk, FontWeight.w800)),
                        const SizedBox(height: 12),
                        _sum('Subtotal', '₹8,480'),
                        _sum('Shipping', 'Free'),
                        _sum('Discount', '-₹500'),
                        const Divider(height: 20),
                        _sum('Total', '₹7,980', bold: true),
                        const Spacer(),
                        Container(
                          height: 38,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: _sInk, borderRadius: BorderRadius.circular(99)),
                          child: Text('Pay with Razorpay', style: _t(12, Colors.white, FontWeight.w800)),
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
    );
  }

  Widget _sum(String a, String b, {bool bold = false}) {
    final w = bold ? FontWeight.w800 : FontWeight.w500;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(child: Text(a, style: _t(11, bold ? _sInk : _sSub, w))),
          Text(b, style: _t(11, _sInk, w)),
        ],
      ),
    );
  }
}

class _CartRow extends StatelessWidget {
  const _CartRow({
    required this.url,
    required this.icon,
    required this.name,
    required this.note,
    required this.price,
    required this.color,
  });

  final String url;
  final IconData icon;
  final String name;
  final String note;
  final String price;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            child: DemoPhoto(
              url: url,
              borderRadius: BorderRadius.circular(12),
              fallbackIcon: icon,
              fallbackColors: [color, color.withValues(alpha: 0.7)],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: _t(12, _sInk, FontWeight.w700)),
                const SizedBox(height: 2),
                Text(note, maxLines: 1, overflow: TextOverflow.ellipsis, style: _t(10, _sSub)),
              ],
            ),
          ),
          Text(price, style: _t(12, _sInk, FontWeight.w800)),
        ],
      ),
    );
  }
}
