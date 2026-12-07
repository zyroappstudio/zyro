import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/// Curated Unsplash CDN URLs used only in demo mock-ups.
///
/// These are public stock photos (not client assets). Each URL is pinned to a
/// specific photo id so demos stay stable. On load failure (offline / tests),
/// [DemoPhoto] falls back to a soft gradient.
abstract final class DemoStock {
  // People / doctors
  static const doctorWoman =
      'https://images.unsplash.com/photo-1559839734-2b71ea197ec2?auto=format&fit=crop&w=640&q=80';
  static const doctorMan =
      'https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?auto=format&fit=crop&w=640&q=80';
  static const patient =
      'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=400&q=80';
  static const avatar =
      'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&w=200&q=80';

  // Food / café (queue + commerce)
  static const cafe =
      'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?auto=format&fit=crop&w=640&q=80';
  static const cappuccino =
      'https://images.unsplash.com/photo-1572442388796-11668a67e53d?auto=format&fit=crop&w=400&q=80';
  static const coldBrew =
      'https://images.unsplash.com/photo-1517701604599-bb29b565090c?auto=format&fit=crop&w=400&q=80';
  static const croissant =
      'https://images.unsplash.com/photo-1555507036-ab1f4038808a?auto=format&fit=crop&w=400&q=80';
  static const cookie =
      'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?auto=format&fit=crop&w=400&q=80';
  static const bakery =
      'https://images.unsplash.com/photo-1509440159596-0249088772ff?auto=format&fit=crop&w=200&q=80';
  static const pharmacy =
      'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?auto=format&fit=crop&w=200&q=80';
  static const salon =
      'https://images.unsplash.com/photo-1560066984-138dadb4c035?auto=format&fit=crop&w=200&q=80';

  // Fitness
  static const gym =
      'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?auto=format&fit=crop&w=800&q=80';
  static const workout =
      'https://images.unsplash.com/photo-1571019614242-c5c5dee9f50b?auto=format&fit=crop&w=800&q=80';
  static const runner =
      'https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?auto=format&fit=crop&w=400&q=80';

  // Fashion / storefront
  static const linenShirt =
      'https://images.unsplash.com/photo-1596755094514-f87e34085b2c?auto=format&fit=crop&w=400&q=80';
  static const watch =
      'https://images.unsplash.com/photo-1524805444758-089113d48a6d?auto=format&fit=crop&w=400&q=80';
  static const backpack =
      'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=400&q=80';
  static const earbuds =
      'https://images.unsplash.com/photo-1590658268037-6bf12165a8df?auto=format&fit=crop&w=400&q=80';
  static const fashionHero =
      'https://images.unsplash.com/photo-1441986300917-64674bd600d8?auto=format&fit=crop&w=1200&q=80';

  // Studio / product
  static const workspace =
      'https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=800&q=80';
}

/// In-memory cache so the same Unsplash URL is only fetched once per session.
final Map<String, Uint8List> _demoPhotoCache = {};

/// Soft stock photo for demos. Loads over HTTP into memory so failures stay
/// silent (no Image Resource Service spam in the debug console).
class DemoPhoto extends StatefulWidget {
  const DemoPhoto({
    super.key,
    required this.url,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.fallbackColors = const [Color(0xFFD7E6EC), Color(0xFF8FB0BF)],
    this.fallbackIcon,
  });

  /// Set `false` in widget tests to skip network and avoid hangs / 400 noise.
  static bool enableNetwork = true;

  final String url;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final List<Color> fallbackColors;
  final IconData? fallbackIcon;

  @override
  State<DemoPhoto> createState() => _DemoPhotoState();
}

class _DemoPhotoState extends State<DemoPhoto> {
  Uint8List? _bytes;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _resolve();
  }

  @override
  void didUpdateWidget(covariant DemoPhoto oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.url != widget.url) {
      _bytes = null;
      _failed = false;
      _resolve();
    }
  }

  Future<void> _resolve() async {
    if (!DemoPhoto.enableNetwork) {
      _failed = true;
      return;
    }

    final cached = _demoPhotoCache[widget.url];
    if (cached != null) {
      _bytes = cached;
      _failed = false;
      return;
    }

    try {
      final res = await http
          .get(Uri.parse(widget.url))
          .timeout(const Duration(seconds: 12));
      if (res.statusCode < 200 || res.statusCode >= 300) {
        throw StateError('HTTP ${res.statusCode}');
      }
      final bytes = res.bodyBytes;
      if (bytes.isEmpty) throw StateError('empty image');
      _demoPhotoCache[widget.url] = bytes;
      if (!mounted) return;
      setState(() {
        _bytes = bytes;
        _failed = false;
      });
    } catch (_) {
      // Swallow — demos must never dump network failures into the console.
      if (!mounted) return;
      setState(() => _failed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final child = (!_failed && _bytes != null)
        ? Image.memory(
            _bytes!,
            fit: widget.fit,
            width: double.infinity,
            height: double.infinity,
            filterQuality: FilterQuality.medium,
            gaplessPlayback: true,
            errorBuilder: (context, error, stackTrace) => _Fallback(
              colors: widget.fallbackColors,
              icon: widget.fallbackIcon,
            ),
          )
        : _Fallback(
            colors: widget.fallbackColors,
            icon: widget.fallbackIcon,
          );

    if (widget.borderRadius == null) return child;
    return ClipRRect(borderRadius: widget.borderRadius!, child: child);
  }
}

class _Fallback extends StatelessWidget {
  const _Fallback({required this.colors, this.icon});

  final List<Color> colors;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors,
        ),
      ),
      child: icon == null
          ? const SizedBox.expand()
          : Center(
              child: Icon(
                icon,
                size: 42,
                color: Colors.white.withValues(alpha: 0.75),
              ),
            ),
    );
  }
}
