import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

/// Premium call-to-action button. [filled] = yellow primary, otherwise ghost.
class StudioButton extends StatefulWidget {
  const StudioButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.filled = true,
    this.icon = Icons.arrow_forward_rounded,
    this.expand = false,
    this.busy = false,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool filled;
  final IconData? icon;
  final bool expand;
  final bool busy;
  final bool compact;

  @override
  State<StudioButton> createState() => _StudioButtonState();
}

class _StudioButtonState extends State<StudioButton> {
  bool _active = false;

  void _set(bool v) {
    if (_active != v) setState(() => _active = v);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null && !widget.busy;
    final fg = widget.filled ? AppColors.obsidian : AppColors.alabaster;

    final content = Row(
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.busy)
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2, color: fg),
          )
        else ...[
          Flexible(
            child: Text(
              widget.label,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.plusJakartaSans(
                fontSize: widget.compact ? 13 : 14,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.3,
                color: fg,
              ),
            ),
          ),
          if (widget.icon != null) ...[
            const SizedBox(width: 10),
            AnimatedSlide(
              duration: const Duration(milliseconds: 180),
              offset: Offset(_active ? 0.25 : 0, 0),
              child: Icon(widget.icon, size: 18, color: fg),
            ),
          ],
        ],
      ],
    );

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      onTap: enabled ? widget.onPressed : null,
      excludeSemantics: true,
      child: AnimatedScale(
        duration: const Duration(milliseconds: 160),
        scale: _active && enabled ? 1.03 : 1,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: widget.filled
                ? LinearGradient(
                    colors: _active
                        ? const [Color(0xFFFFE45C), AppColors.yellow]
                        : const [AppColors.yellow, Color(0xFFF2C300)],
                  )
                : null,
            border: widget.filled
                ? null
                : Border.all(
                    color: _active
                        ? AppColors.yellow
                        : AppColors.alabaster.withValues(alpha: 0.28),
                  ),
            boxShadow: [
              if (widget.filled && _active)
                BoxShadow(
                  color: AppColors.yellow.withValues(alpha: 0.38),
                  blurRadius: 28,
                  offset: const Offset(0, 10),
                ),
            ],
          ),
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: enabled ? widget.onPressed : null,
              onHover: _set,
              onFocusChange: _set,
              hoverColor: Colors.transparent,
              splashColor: AppColors.yellow.withValues(alpha: 0.18),
              highlightColor: Colors.transparent,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: widget.compact ? 20 : 28,
                  vertical: widget.compact ? 13 : 18,
                ),
                child: content,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
