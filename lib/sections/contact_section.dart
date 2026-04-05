// lib/sections/contact_section.dart
// Contact form (Formspree integration) + social links + location

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';
import '../core/widgets/animated_section.dart';
import '../core/widgets/responsive_builder.dart';
import '../core/widgets/section_title.dart';
import '../data/portfolio_data.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.surface,
      padding: EdgeInsets.symmetric(
        horizontal: context.horizontalPadding,
        vertical: context.sectionPadding,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            children: [
              const AnimatedSection(
                child: SectionTitle(
                  label: '07 — Contact',
                  title: 'Get In Touch',
                  subtitle:
                      'Have a project in mind? I\'d love to hear from you. '
                      'Let\'s build something great together.',
                ),
              ),
              const SizedBox(height: 30),
              ResponsiveBuilder(
                builder: (context, isMobile, isTablet, isDesktop) {
                  if (isDesktop) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _ContactInfo()),
                        const SizedBox(width: 60),
                        Expanded(flex: 3, child: _ContactForm()),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      _ContactInfo(),
                      const SizedBox(height: 40),
                      _ContactForm(),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Contact Info ──────────────────────────────────────────────────────────────
class _ContactInfo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Let\'s Talk', style: AppTextStyles.h3()),
          const SizedBox(height: 16),
          Text(
            'I\'m currently open to freelance opportunities and full-time roles. '
            'Whether you have a question or just want to say hi, my inbox is always open!',
            style: AppTextStyles.bodyMedium(),
          ),
          const SizedBox(height: 32),

          const _ContactInfoItem(
            icon: Icons.email_outlined,
            label: 'Email',
            value: PortfolioData.email,
            url: 'mailto:${PortfolioData.email}',
          ),
          const SizedBox(height: 16),
          const _ContactInfoItem(
            icon: Icons.phone_outlined,
            label: 'Phone',
            value: PortfolioData.phone,
            url: 'tel:${PortfolioData.phone}',
          ),
          const SizedBox(height: 16),
          const _ContactInfoItem(
            icon: Icons.location_on_outlined,
            label: 'Location',
            value: PortfolioData.location,
            url: null,
          ),

          const SizedBox(height: 40),

          // Social links
          Text('Find me on', style: AppTextStyles.h4()),
          const SizedBox(height: 16),
          const Wrap(
            alignment: WrapAlignment.center,
            spacing: 8, // horizontal space between items
            runSpacing: 8,
            children: [
              _SocialCard(
                icon: FontAwesomeIcons.github,
                label: 'GitHub',
                url: PortfolioData.github,
              ),
              SizedBox(width: 12),
              _SocialCard(
                icon: FontAwesomeIcons.facebook,
                label: 'Facebook',
                url: PortfolioData.facebook,
              ),
              SizedBox(width: 12),
              _SocialCard(
                icon: FontAwesomeIcons.instagram,
                label: 'Instagram',
                url: PortfolioData.instagram,
              ),
              SizedBox(width: 12),
              _SocialCard(
                icon: FontAwesomeIcons.xTwitter,
                label: 'Twitter',
                url: PortfolioData.xTwitter,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactInfoItem extends StatelessWidget {
  const _ContactInfoItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.url,
  });

  final IconData icon;
  final String label;
  final String value;
  final String? url;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: url != null ? () => launchUrl(Uri.parse(url!)) : null,
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
              border:
                  Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
            ),
            child: Icon(icon, color: AppColors.primary, size: 18),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyles.label()),
              Text(
                value,
                style: AppTextStyles.bodySmall().copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SocialCard extends StatefulWidget {
  const _SocialCard({
    required this.icon,
    required this.label,
    required this.url,
  });
  final IconData icon;
  final String label;
  final String url;

  @override
  State<_SocialCard> createState() => _SocialCardState();
}

class _SocialCardState extends State<_SocialCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => launchUrl(Uri.parse(widget.url),
            mode: LaunchMode.externalApplication),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: _hovered
                ? AppColors.primary.withValues(alpha: 0.1)
                : AppColors.surfaceElevated,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _hovered ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FaIcon(widget.icon,
                  size: 16,
                  color:
                      _hovered ? AppColors.primary : AppColors.textSecondary),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: AppTextStyles.label().copyWith(
                  color: _hovered ? AppColors.primary : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Contact Form ──────────────────────────────────────────────────────────────
class _ContactForm extends StatefulWidget {
  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _messageCtrl = TextEditingController();

  bool _sending = false;
  String? _feedback;
  bool _success = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _subjectCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _sending = true;
      _feedback = null;
    });

    // Open Gmail web compose with pre-filled fields
    final subject = Uri.encodeComponent(_subjectCtrl.text);
    final body = Uri.encodeComponent(
      'Name: ${_nameCtrl.text}\nEmail: ${_emailCtrl.text}\n\nMessage:\n${_messageCtrl.text}',
    );

    final gmailUrl =
        'https://mail.google.com/mail/?view=cm&fs=1&to=${PortfolioData.email}&su=$subject&body=$body';

    try {
      await launchUrl(
        Uri.parse(gmailUrl),
        mode: LaunchMode.externalApplication,
      );

      setState(() {
        _sending = false;
        _success = true;
        _feedback = '✅ Opening Gmail in your browser...';
      });

      // Clear the form after opening Gmail
      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          _formKey.currentState!.reset();
          _nameCtrl.clear();
          _emailCtrl.clear();
          _subjectCtrl.clear();
          _messageCtrl.clear();

          // Clear feedback after 3 seconds
          Future.delayed(const Duration(seconds: 3), () {
            if (mounted) {
              setState(() => _feedback = null);
            }
          });
        }
      });
    } catch (e) {
      setState(() {
        _sending = false;
        _success = false;
        _feedback =
            '❌ Could not open Gmail. Please email ${PortfolioData.email} directly.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(
      delay: const Duration(milliseconds: 200),
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Send a Message', style: AppTextStyles.h4()),
              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: _FormField(
                      controller: _nameCtrl,
                      label: 'Your Name',
                      hint: 'John Doe',
                      validator: (v) =>
                          v!.isEmpty ? 'Please enter your name' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _FormField(
                      controller: _emailCtrl,
                      label: 'Email Address',
                      hint: 'john@example.com',
                      keyboardType: TextInputType.emailAddress,
                      validator: (v) => !v!.contains('@')
                          ? 'Please enter a valid email'
                          : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              _FormField(
                controller: _subjectCtrl,
                label: 'Subject',
                hint: 'Project Inquiry / Collaboration...',
                validator: (v) => v!.isEmpty ? 'Please enter a subject' : null,
              ),
              const SizedBox(height: 16),

              _FormField(
                controller: _messageCtrl,
                label: 'Message',
                hint: 'Tell me about your project...',
                maxLines: 5,
                validator: (v) =>
                    v!.length < 10 ? 'Message is too short' : null,
              ),
              const SizedBox(height: 24),

              // Feedback
              if (_feedback != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _success
                        ? AppColors.primary.withValues(alpha: 0.1)
                        : Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: _success
                          ? AppColors.primary.withValues(alpha: 0.3)
                          : Colors.red.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    _feedback!,
                    style: AppTextStyles.bodySmall().copyWith(
                      color: _success ? AppColors.primary : Colors.red[300],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Submit button
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: _sending ? null : _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.zero,
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: _sending ? null : AppColors.primaryGradient,
                      color: _sending ? AppColors.surfaceElevated : null,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: _sending
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.primary,
                              ),
                            )
                          : Text(
                              'Send Message',
                              style: AppTextStyles.button()
                                  .copyWith(color: Colors.white),
                            ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'This will open Gmail compose in your browser with your message pre-filled.',
                style: AppTextStyles.bodySmall()
                    .copyWith(color: AppColors.textMuted),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.controller,
    required this.label,
    required this.hint,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.label()),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          validator: validator,
          style:
              AppTextStyles.bodySmall().copyWith(color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.bodySmall(),
            filled: true,
            fillColor: AppColors.surfaceElevated,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide:
                  const BorderSide(color: AppColors.primary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
