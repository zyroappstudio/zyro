import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../data/content.dart';
import '../services/contact_service.dart';
import '../theme/app_colors.dart';
import 'buttons.dart';
import 'responsive.dart';
import 'section_shell.dart';
import 'split_backdrop.dart';
import 'viewport_progress.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({
    super.key,
    this.service = const MailtoContactService(),
  });

  final ContactService service;

  @override
  State<ContactSection> createState() => ContactSectionState();
}

class ContactSectionState extends State<ContactSection> {
  static const otherService = 'Something else';

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _message = TextEditingController();
  String? _service;
  bool _busy = false;
  ContactOutcome? _outcome;

  static List<String> get serviceOptions => [
    for (final s in StudioContent.services) s.title,
    otherService,
  ];

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _message.dispose();
    super.dispose();
  }

  /// Called from service cards / project dialogs to pre-select a service.
  void selectService(String title) {
    setState(() {
      _service = serviceOptions.contains(title) ? title : otherService;
      _outcome = null;
    });
  }

  Future<void> _submit() async {
    if (_busy) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _busy = true);
    final outcome = await widget.service.send(
      Enquiry(
        name: _name.text.trim(),
        email: _email.text.trim(),
        phone: _phone.text.trim(),
        service: _service!,
        message: _message.text.trim(),
      ),
    );
    if (!mounted) return;
    setState(() {
      _busy = false;
      _outcome = outcome;
    });
    if (outcome == ContactOutcome.emailOpened) {
      _name.clear();
      _email.clear();
      _phone.clear();
      _message.clear();
      _service = null;
      _formKey.currentState?.reset();
    }
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= Responsive.tabletMax;

    const intro = _ContactIntro();
    final form = _buildFormCard();

    return SectionShell(
      light: true,
      split: SplitBackdropStyle.vertical,
      child: wide
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(flex: 5, child: intro),
                const SizedBox(width: 56),
                Expanded(flex: 6, child: form),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [intro, const SizedBox(height: 40), form],
            ),
    );
  }

  Widget _buildFormCard() {
    return Reveal(
      dy: 40,
      child: Container(
        padding: EdgeInsets.all(Responsive.isMobile(context) ? 20 : 32),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.surfaceHigh, AppColors.surface],
          ),
          border: Border.all(color: AppColors.line),
        ),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: AutofillGroup(
            child: LayoutBuilder(
              builder: (context, c) {
                final twoCol = c.maxWidth >= 520;
                Widget pair(Widget a, Widget b) => twoCol
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: a),
                          const SizedBox(width: 16),
                          Expanded(child: b),
                        ],
                      )
                    : Column(children: [a, const SizedBox(height: 16), b]);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    pair(
                      TextFormField(
                        controller: _name,
                        textInputAction: TextInputAction.next,
                        autofillHints: const [AutofillHints.name],
                        decoration: const InputDecoration(labelText: 'Name *'),
                        validator: ContactValidators.name,
                      ),
                      TextFormField(
                        controller: _email,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.emailAddress,
                        autofillHints: const [AutofillHints.email],
                        decoration: const InputDecoration(labelText: 'Email *'),
                        validator: ContactValidators.email,
                      ),
                    ),
                    const SizedBox(height: 16),
                    pair(
                      TextFormField(
                        controller: _phone,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.phone,
                        autofillHints: const [AutofillHints.telephoneNumber],
                        decoration: const InputDecoration(
                          labelText: 'Phone (optional)',
                        ),
                        validator: ContactValidators.phone,
                      ),
                      DropdownButtonFormField<String>(
                        key: ValueKey(_service),
                        initialValue: _service,
                        isExpanded: true,
                        dropdownColor: AppColors.surfaceHigh,
                        decoration: const InputDecoration(
                          labelText: 'Service required *',
                        ),
                        items: [
                          for (final s in serviceOptions)
                            DropdownMenuItem(
                              value: s,
                              child: Text(s, overflow: TextOverflow.ellipsis),
                            ),
                        ],
                        onChanged: (v) => setState(() => _service = v),
                        validator: ContactValidators.service,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _message,
                      minLines: 5,
                      maxLines: 8,
                      maxLength: 2000,
                      keyboardType: TextInputType.multiline,
                      decoration: const InputDecoration(
                        labelText: 'Project description *',
                        alignLabelWithHint: true,
                      ),
                      validator: ContactValidators.message,
                    ),
                    const SizedBox(height: 12),
                    if (_outcome != null) ...[
                      _OutcomeBanner(outcome: _outcome!),
                      const SizedBox(height: 16),
                    ],
                    Align(
                      alignment: Alignment.centerLeft,
                      child: StudioButton(
                        label: _busy ? 'Sending…' : 'Send Enquiry',
                        icon: Icons.send_rounded,
                        busy: _busy,
                        expand: !twoCol,
                        onPressed: _submit,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactIntro extends StatelessWidget {
  const _ContactIntro();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeading(
          eyebrow: 'Contact',
          title: 'Let’s build something great together.',
          intro:
              'Tell us what you have in mind. Share a few details and we '
              'will get back to you with the next steps.',
          light: true,
        ),
        const SizedBox(height: 36),
        Reveal(
          dy: 30,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = 0; i < StudioContent.processSteps.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.obsidian.withValues(alpha: 0.35),
                          ),
                          color: AppColors.yellow.withValues(alpha: 0.2),
                        ),
                        child: Text(
                          '${i + 1}',
                          style: GoogleFonts.syne(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: AppColors.obsidian,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            StudioContent.processSteps[i],
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 15,
                              color: AppColors.obsidian,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 8),
              const _InfoRow(
                icon: Icons.place_outlined,
                text: StudioContent.location,
              ),
              if (StudioContent.contactEmail.isNotEmpty)
                const _InfoRow(
                  icon: Icons.mail_outline_rounded,
                  text: StudioContent.contactEmail,
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.yellow),
          const SizedBox(width: 12),
          Flexible(
            child: SelectableText(
              text,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                color: AppColors.inkMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OutcomeBanner extends StatelessWidget {
  const _OutcomeBanner({required this.outcome});

  final ContactOutcome outcome;

  @override
  Widget build(BuildContext context) {
    final (icon, color, text) = switch (outcome) {
      ContactOutcome.emailOpened => (
        Icons.check_circle_outline_rounded,
        AppColors.yellow,
        'Thank you! Your email app has opened with your enquiry — press '
            'send there to deliver it to us.',
      ),
      ContactOutcome.notConfigured => (
        Icons.info_outline_rounded,
        const Color(0xFFFFB74D),
        'Online delivery is not connected yet, so nothing was sent. Your '
            'enquiry has been copied to your clipboard so you can paste it '
            'into an email to us.',
      ),
      ContactOutcome.failed => (
        Icons.error_outline_rounded,
        const Color(0xFFFF6B5E),
        'We could not open your email app. Please try again or contact us '
            'directly.',
      ),
    };

    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.5)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  height: 1.55,
                  color: AppColors.alabaster,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
