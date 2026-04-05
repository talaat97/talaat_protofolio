// lib/sections/footer_section.dart
// Copyright line + quick nav links + "Built with Flutter ❤️" badge

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';
import '../data/portfolio_data.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({
    super.key,
    required this.onNavTap,
  });

  final void Function(String) onNavTap;

  static const List<(String, String)> _links = [
    ('About', 'about'),
    ('Skills', 'skills'),
    ('Projects', 'projects'),
    ('Experience', 'experience'),
    ('Contact', 'contact'),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 600;

    return Container(
      width: double.infinity,
      color: const Color(0xFF07070C),
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 24 : 80,
        vertical: 40,
      ),
      child: Column(
        children: [
          // Divider
          Container(
            height: 1,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  AppColors.border,
                  Colors.transparent,
                ],
              ),
            ),
          ),
          const SizedBox(height: 40),

          // Main footer row
          isMobile
              ? Column(
                  children: [
                    _buildLogo(),
                    const SizedBox(height: 24),
                    _buildNavLinks(isMobile: true),
                    const SizedBox(height: 24),
                    _buildSocialRow(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildLogo(),
                    const Spacer(),
                    _buildNavLinks(isMobile: false),
                    const Spacer(),
                    _buildSocialRow(),
                  ],
                ),

          const SizedBox(height: 40),

          // Divider
          Container(height: 1, color: AppColors.border),
          const SizedBox(height: 24),

          // Bottom bar
          isMobile
              ? Column(
                  children: [
                    _copyright(),
                    const SizedBox(height: 12),
                    _flutterBadge(),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _copyright(),
                    _flutterBadge(),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _buildLogo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
              child: const Center(
                child: Text(
                  'T',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              PortfolioData.name,
              style: AppTextStyles.h4(),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Flutter Developer',
          style: AppTextStyles.bodySmall(),
        ),
        const SizedBox(height: 4),
        Text(
          PortfolioData.location,
          style: AppTextStyles.bodySmall().copyWith(
            color: AppColors.textMuted,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _buildNavLinks({required bool isMobile}) {
    return Column(
      crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text('Quick Links', style: AppTextStyles.h4(fontSize: 15)),
        const SizedBox(height: 16),
        ..._links.map(
          (l) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onTap: () => onNavTap(l.$2),
              child: Text(
                l.$1,
                style: AppTextStyles.bodySmall().copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Connect', style: AppTextStyles.h4(fontSize: 15)),
        const SizedBox(height: 16),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _FooterSocial(
              icon: FontAwesomeIcons.github,
              url: PortfolioData.github,
              label: 'GitHub',
            ),
            const SizedBox(width: 16),
            _FooterSocial(
              icon: FontAwesomeIcons.linkedin,
              url: PortfolioData.linkedin,
              label: 'LinkedIn',
            ),
            const SizedBox(width: 16),
            _FooterSocial(
              icon: FontAwesomeIcons.envelope,
              url: 'mailto:${PortfolioData.email}',
              label: 'Email',
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          PortfolioData.email,
          style: AppTextStyles.bodySmall().copyWith(
            color: AppColors.primary,
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  Widget _copyright() {
    return Text(
      '© ${DateTime.now().year} ${PortfolioData.name}. All rights reserved.',
      style: AppTextStyles.bodySmall().copyWith(
        color: AppColors.textMuted,
        fontSize: 13,
      ),
    );
  }

  Widget _flutterBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(50),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.flutter_dash, color: AppColors.primary, size: 16),
          const SizedBox(width: 6),
          Text(
            'Built with Flutter ❤️',
            style: AppTextStyles.label().copyWith(color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}

class _FooterSocial extends StatefulWidget {
  const _FooterSocial({
    required this.icon,
    required this.url,
    required this.label,
  });
  final IconData icon;
  final String url;
  final String label;

  @override
  State<_FooterSocial> createState() => _FooterSocialState();
}

class _FooterSocialState extends State<_FooterSocial> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () =>
            launchUrl(Uri.parse(widget.url), mode: LaunchMode.externalApplication),
        child: Tooltip(
          message: widget.label,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _hovered
                  ? AppColors.primary.withValues(alpha: 0.15)
                  : AppColors.surfaceElevated,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: _hovered ? AppColors.primary : AppColors.border,
              ),
            ),
            child: Center(
              child: FaIcon(
                widget.icon,
                size: 15,
                color: _hovered ? AppColors.primary : AppColors.textMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
