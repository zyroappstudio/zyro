import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/content.dart';
import '../theme/app_colors.dart';
import 'bs_monogram.dart';
import 'buttons.dart';

class SiteHeader extends StatelessWidget {
  const SiteHeader({
    super.key,
    required this.compact,
    required this.activeId,
    required this.onNav,
    required this.onCta,
  });

  final bool compact;
  final String activeId;
  final void Function(String id) onNav;
  final VoidCallback onCta;

  static const fullNavBreakpoint = 1100.0;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final full = width >= fullNavBreakpoint;
    final brandText = Text(
      StudioContent.brand,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.syne(
        fontSize: width < 380 ? 12 : 14,
        fontWeight: FontWeight.w800,
        letterSpacing: width < 380 ? 1.8 : 2.6,
        color: AppColors.alabaster,
      ),
    );
    final brand = Semantics(
      button: true,
      label: 'ZYRO APP STUDIO — back to top',
      onTap: () => onNav('home'),
      excludeSemantics: true,
      child: InkWell(
        onTap: () => onNav('home'),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const BsMonogram(size: 34),
              const SizedBox(width: 12),
              if (full) brandText else Flexible(child: brandText),
            ],
          ),
        ),
      ),
    );

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: compact ? 18 : 0,
          sigmaY: compact ? 18 : 0,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 240),
          padding: EdgeInsets.symmetric(
            horizontal: full ? 40 : 18,
            vertical: compact ? 10 : 18,
          ),
          decoration: BoxDecoration(
            color: AppColors.obsidian.withValues(alpha: compact ? 0.78 : 0.0),
            border: Border(
              bottom: BorderSide(
                color: AppColors.line.withValues(alpha: compact ? 1 : 0),
              ),
            ),
          ),
          child: Row(
            children: [
              if (full) brand else Expanded(child: brand),
              if (full)
                Expanded(
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          for (final item in StudioContent.nav)
                            _NavLink(
                              item: item,
                              active: item.id == activeId,
                              onTap: () => onNav(item.id),
                            ),
                          const SizedBox(width: 16),
                          StudioButton(
                            label: 'Start a Project',
                            compact: true,
                            onPressed: onCta,
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                IconButton(
                  tooltip: 'Open menu',
                  onPressed: () => _openMenu(context),
                  icon: const Icon(
                    Icons.menu_rounded,
                    color: AppColors.alabaster,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _openMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.charcoal,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final item in StudioContent.nav)
                  ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    title: Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.syne(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: item.id == activeId
                            ? AppColors.yellow
                            : AppColors.alabaster,
                      ),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_rounded,
                      color: AppColors.muted,
                      size: 18,
                    ),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      onNav(item.id);
                    },
                  ),
                const SizedBox(height: 16),
                StudioButton(
                  label: 'Start a Project',
                  expand: true,
                  onPressed: () {
                    Navigator.pop(sheetContext);
                    onCta();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.item,
    required this.active,
    required this.onTap,
  });

  final NavItem item;
  final bool active;
  final VoidCallback onTap;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final lit = _hover || widget.active;
    return Semantics(
      button: true,
      selected: widget.active,
      label: widget.item.label,
      onTap: widget.onTap,
      excludeSemantics: true,
      child: InkWell(
        onTap: widget.onTap,
        onHover: (v) => setState(() => _hover = v),
        onFocusChange: (v) => setState(() => _hover = v),
        borderRadius: BorderRadius.circular(8),
        hoverColor: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: lit ? AppColors.yellow : AppColors.titanium,
                ),
              ),
              const SizedBox(height: 4),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: lit ? 18 : 0,
                color: AppColors.yellow,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
