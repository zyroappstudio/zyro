import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Dark card with a subtle gradient that lifts and glows yellow on hover or
/// keyboard focus. Optionally tappable.
class HoverCard extends StatefulWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.onTap,
    this.semanticLabel,
    this.padding = const EdgeInsets.all(28),
    this.radius = 20,
    this.light = false,
  });

  final Widget child;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final EdgeInsetsGeometry padding;
  final double radius;

  /// Light surface for paper/white sections.
  final bool light;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _active = false;

  void _set(bool v) {
    if (_active != v) setState(() => _active = v);
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(widget.radius);

    Widget card = MouseRegion(
      onEnter: (_) => _set(true),
      onExit: (_) => _set(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _active ? -6 : 0, 0),
        decoration: BoxDecoration(
          borderRadius: radius,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: widget.light
                ? [
                    Colors.white,
                    _active
                        ? Color.alphaBlend(
                            AppColors.yellow.withValues(alpha: 0.12),
                            const Color(0xFFF3F1EC),
                          )
                        : const Color(0xFFF3F1EC),
                  ]
                : [
                    AppColors.surfaceHigh,
                    _active
                        ? Color.alphaBlend(
                            AppColors.yellow.withValues(alpha: 0.07),
                            AppColors.surface,
                          )
                        : AppColors.charcoal,
                  ],
          ),
          border: Border.all(
            color: _active
                ? AppColors.yellow.withValues(alpha: 0.7)
                : widget.light
                ? AppColors.obsidian.withValues(alpha: 0.1)
                : AppColors.line,
          ),
          boxShadow: [
            BoxShadow(
              color: widget.light
                  ? Colors.black.withValues(alpha: _active ? 0.1 : 0.05)
                  : AppColors.yellow.withValues(alpha: _active ? 0.14 : 0),
              blurRadius: widget.light ? 24 : 36,
              offset: Offset(0, widget.light ? 12 : 18),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: radius,
            onTap: widget.onTap,
            onFocusChange: _set,
            hoverColor: Colors.transparent,
            splashColor: AppColors.yellow.withValues(alpha: 0.06),
            highlightColor: Colors.transparent,
            child: Padding(padding: widget.padding, child: widget.child),
          ),
        ),
      ),
    );

    if (widget.onTap != null && widget.semanticLabel != null) {
      card = Semantics(
        button: true,
        label: widget.semanticLabel,
        onTap: widget.onTap,
        excludeSemantics: true,
        child: card,
      );
    }
    return card;
  }
}
