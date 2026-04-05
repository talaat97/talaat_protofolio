// lib/sections/nav_bar.dart
// Desktop: horizontal AppBar with anchor links
// Mobile: hamburger icon opening a Drawer

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/colors.dart';
import '../core/constants/dimensions.dart';
import '../core/constants/text_styles.dart';
import '../core/widgets/responsive_builder.dart';
import '../data/portfolio_data.dart';

class NavBar extends StatefulWidget {
  const NavBar({
    super.key,
    required this.onNavTap,
    required this.scrollController,
  });

  final void Function(String section) onNavTap;
  final ScrollController scrollController;

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  bool _scrolled = false;

  static const List<_NavItem> _items = [
    _NavItem('About', 'about'),
    _NavItem('Skills', 'skills'),
    _NavItem('Projects', 'projects'),
    _NavItem('Experience', 'experience'),
    _NavItem('Contact', 'contact'),
  ];

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    final scrolled = widget.scrollController.offset > 60;
    if (scrolled != _scrolled) {
      setState(() => _scrolled = scrolled);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, isMobile, isTablet, isDesktop) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          height: AppDimensions.navHeight,
          decoration: BoxDecoration(
            color: _scrolled
                ? AppColors.surface.withValues(alpha: 0.95)
                : Colors.transparent,
            boxShadow: _scrolled
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
            border: _scrolled
                ? const Border(
                    bottom: BorderSide(
                        color: AppColors.border, width: 1))
                : null,
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: context.horizontalPadding,
            ),
            child: Row(
              children: [
                // Logo / Name
                _buildLogo(),
                const Spacer(),
                if (isDesktop) ...[
                  // Desktop nav links
                  ..._items.map((item) => _NavLink(
                        label: item.label,
                        onTap: () => widget.onNavTap(item.section),
                      )),
                  const SizedBox(width: 20),
                  _HireButton(onTap: () => widget.onNavTap('contact')),
                ] else ...[
                  // Mobile hamburger
                  Builder(
                    builder: (ctx) => GestureDetector(
                      onTap: () => Scaffold.of(ctx).openEndDrawer(),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.border),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.menu_rounded,
                          color: AppColors.textSecondary,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLogo() {
    return GestureDetector(
      onTap: () => widget.onNavTap('hero'),
      child: Row(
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
            'Talaat',
            style: AppTextStyles.h4().copyWith(
              color: AppColors.textPrimary,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Drawer for mobile ────────────────────────────────────────────────────────

class PortfolioDrawer extends StatelessWidget {
  const PortfolioDrawer({
    super.key,
    required this.onNavTap,
  });

  final void Function(String) onNavTap;

  static const List<_NavItem> _items = [
    _NavItem('Home', 'hero'),
    _NavItem('About', 'about'),
    _NavItem('Skills', 'skills'),
    _NavItem('Projects', 'projects'),
    _NavItem('Experience', 'experience'),
    _NavItem('Contact', 'contact'),
  ];

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Menu', style: AppTextStyles.h3()),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded,
                        color: AppColors.textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              ..._items.map((item) => _DrawerLink(
                    label: item.label,
                    onTap: () {
                      Navigator.of(context).pop();
                      onNavTap(item.section);
                    },
                  )),
              const Spacer(),
              // Social row
              const Row(
                children: [
                  _SocialIconBtn(
                    icon: FontAwesomeIcons.github,
                    url: PortfolioData.github,
                  ),
                  SizedBox(width: 16),
                  _SocialIconBtn(
                    icon: FontAwesomeIcons.linkedin,
                    url: PortfolioData.linkedin,
                  ),
                  SizedBox(width: 16),
                  _SocialIconBtn(
                    icon: FontAwesomeIcons.envelope,
                    url: 'mailto:${PortfolioData.email}',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Small private widgets ─────────────────────────────────────────────────────

class _NavItem {
  final String label;
  final String section;
  const _NavItem(this.label, this.section);
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: AppTextStyles.navLink().copyWith(
                  color: _hovered
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
              ),
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                height: 2,
                width: _hovered ? 20 : 0,
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.all(Radius.circular(1)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HireButton extends StatefulWidget {
  const _HireButton({required this.onTap});
  final VoidCallback onTap;
  @override
  State<_HireButton> createState() => _HireButtonState();
}

class _HireButtonState extends State<_HireButton> {
  bool _hovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            gradient: _hovered ? AppColors.primaryGradient : null,
            border: Border.all(color: AppColors.primary),
            borderRadius: BorderRadius.circular(8),
            color: _hovered ? null : Colors.transparent,
          ),
          child: Text(
            'Hire Me',
            style: AppTextStyles.button().copyWith(
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}

class _DrawerLink extends StatelessWidget {
  const _DrawerLink({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: const BoxDecoration(
          border: Border(
            bottom: BorderSide(color: AppColors.border, width: 1),
          ),
        ),
        child: Text(label, style: AppTextStyles.h4()),
      ),
    );
  }
}

class _SocialIconBtn extends StatelessWidget {
  const _SocialIconBtn({required this.icon, required this.url});
  final IconData icon;
  final String url;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => launchUrl(Uri.parse(url)),
      child: FaIcon(icon, color: AppColors.textSecondary, size: 20),
    );
  }
}
