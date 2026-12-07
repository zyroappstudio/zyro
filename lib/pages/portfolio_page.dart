import 'package:flutter/material.dart';

import '../data/content.dart';
import '../services/contact_service.dart';
import '../theme/app_colors.dart';
import '../widgets/about_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/origin_systems_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/scroll_story.dart';
import '../widgets/services_section.dart';
import '../widgets/site_footer.dart';
import '../widgets/site_header.dart';
import '../widgets/technologies_section.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({
    super.key,
    this.contactService = const MailtoContactService(),
  });

  final ContactService contactService;

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();
  final _contactSectionKey = GlobalKey<ContactSectionState>();

  /// One key per nav target (except `home`, which scrolls to the top).
  final _keys = <String, GlobalKey>{
    for (final item in StudioContent.nav)
      if (item.id != 'home') item.id: GlobalKey(debugLabel: item.id),
  };

  bool _compactHeader = false;
  String _activeId = 'home';

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    final compact = _scrollController.offset > 40;
    final active = _computeActive();
    if (compact != _compactHeader || active != _activeId) {
      setState(() {
        _compactHeader = compact;
        _activeId = active;
      });
    }
  }

  /// The last section whose top has crossed 40% of the viewport.
  String _computeActive() {
    final threshold = MediaQuery.sizeOf(context).height * 0.4;
    var active = 'home';
    for (final entry in _keys.entries) {
      final box = entry.value.currentContext?.findRenderObject();
      if (box is RenderBox && box.attached) {
        if (box.localToGlobal(Offset.zero).dy <= threshold) active = entry.key;
      }
    }
    return active;
  }

  Future<void> _scrollTo(String id) async {
    if (id == 'home') {
      await _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );
      return;
    }
    final context = _keys[id]?.currentContext;
    if (context == null) return;
    await Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
    );
  }

  void _enquire([String? service]) {
    if (service != null) {
      _contactSectionKey.currentState?.selectService(service);
    }
    _scrollTo('contact');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.obsidian,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomScrollView(
              controller: _scrollController,
              slivers: [
                SliverToBoxAdapter(
                  child: _HeroParallax(
                    controller: _scrollController,
                    child: HeroSection(
                      onPrimaryCta: _enquire,
                      onSecondaryCta: () => _scrollTo('work'),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: KeyedSubtree(
                    key: _keys['systems'],
                    child: OriginSystemsSection(
                      onWorkInfo: () => _scrollTo('work'),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: KeyedSubtree(
                    key: _keys['services'],
                    child: ServicesSection(onEnquire: (s) => _enquire(s.title)),
                  ),
                ),
                const ScrollStorySliver(),
                SliverToBoxAdapter(
                  child: KeyedSubtree(
                    key: _keys['work'],
                    child: ProjectsSection(onStartSimilar: _enquire),
                  ),
                ),
                SliverToBoxAdapter(
                  child: KeyedSubtree(
                    key: _keys['about'],
                    child: const AboutSection(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: KeyedSubtree(
                    key: _keys['technologies'],
                    child: const TechnologiesSection(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: KeyedSubtree(
                    key: _keys['contact'],
                    child: ContactSection(
                      key: _contactSectionKey,
                      service: widget.contactService,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SiteFooter(onNav: _scrollTo)),
              ],
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: _ScrollBar(controller: _scrollController),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SiteHeader(
              compact: _compactHeader,
              activeId: _activeId,
              onNav: _scrollTo,
              onCta: _enquire,
            ),
          ),
        ],
      ),
    );
  }
}

/// Hero drifts up slower than the page, fades and shrinks as you leave it.
class _HeroParallax extends StatelessWidget {
  const _HeroParallax({required this.controller, required this.child});

  final ScrollController controller;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final vh = MediaQuery.sizeOf(context).height;
    return ClipRect(
      child: AnimatedBuilder(
        animation: controller,
        child: child,
        builder: (context, child) {
          final offset = controller.hasClients ? controller.offset : 0.0;
          final t = (offset / vh).clamp(0.0, 1.0);
          return Opacity(
            opacity: 1 - t * 0.7,
            child: Transform.translate(
              offset: Offset(0, offset * 0.3),
              child: child,
            ),
          );
        },
      ),
    );
  }
}

/// Thin yellow progress line along the top of the screen.
class _ScrollBar extends StatelessWidget {
  const _ScrollBar({required this.controller});

  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        var value = 0.0;
        if (controller.hasClients && controller.position.hasContentDimensions) {
          final max = controller.position.maxScrollExtent;
          if (max > 0) value = (controller.offset / max).clamp(0.0, 1.0);
        }
        return Align(
          alignment: Alignment.centerLeft,
          child: FractionallySizedBox(
            widthFactor: value,
            child: Container(
              height: 3,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.goldDeep, AppColors.yellow],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
