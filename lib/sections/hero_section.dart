// lib/sections/hero_section.dart
// Full-screen hero with:
//  • animated particle CustomPainter background
//  • typewriter subtitle via animated_text_kit
//  • CTA buttons (View Work / Download CV)
//  • Social links row

import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';
import '../core/widgets/responsive_builder.dart';
import '../data/portfolio_data.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onViewWork,
  });

  final VoidCallback onViewWork;

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, isMobile, isTablet, isDesktop) {
        return Container(
          width: double.infinity,
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          decoration: const BoxDecoration(
            color: AppColors.background,
          ),
          child: Stack(
            children: [
              // Animated particle background
              const Positioned.fill(child: _ParticleBackground()),

              // Gradient overlay
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.topRight,
                      radius: 1.2,
                      colors: [
                        AppColors.primary.withValues(alpha: 0.06),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              // Main content
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.horizontalPadding,
                    vertical: 100,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 860),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Badge
                        _buildAvailableBadge()
                            .animate()
                            .fadeIn(delay: 200.ms, duration: 600.ms)
                            .slideY(begin: -0.3, end: 0),

                        const SizedBox(height: 24),

                        // Name
                        Text(
                          'Welcome to my portfolio, I\'m ${PortfolioData.firstName} 👋',
                          style: AppTextStyles.heroName(
                            fontSize: isMobile
                                ? 38
                                : isTablet
                                    ? 52
                                    : 68,
                          ),
                          textAlign: TextAlign.center,
                        )
                            .animate()
                            .fadeIn(delay: 400.ms, duration: 700.ms)
                            .slideY(begin: 0.3, end: 0),

                        const SizedBox(height: 16),

                        // Typewriter
                        SizedBox(
                          height: isMobile ? 44 : 54,
                          child: AnimatedTextKit(
                            animatedTexts: PortfolioData.typewriterStrings
                                .map((s) => TypewriterAnimatedText(
                                      s,
                                      textStyle: AppTextStyles.heroSubtitle(
                                        fontSize: isMobile ? 20 : 28,
                                      ),
                                      speed: const Duration(milliseconds: 80),
                                      cursor: '|',
                                    ))
                                .toList(),
                            repeatForever: true,
                            pause: const Duration(milliseconds: 1500),
                          ),
                        ).animate().fadeIn(delay: 700.ms, duration: 600.ms),

                        const SizedBox(height: 20),

                        // Bio
                        Text(
                          PortfolioData.heroBio,
                          style: AppTextStyles.bodyLarge(
                            fontSize: isMobile ? 15 : 18,
                          ),
                          textAlign: TextAlign.center,
                        ).animate().fadeIn(delay: 900.ms, duration: 600.ms),

                        const SizedBox(height: 40),

                        // CTA buttons
                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          alignment: WrapAlignment.center,
                          children: [
                            _PrimaryButton(
                              label: 'View My Work',
                              icon: Icons.arrow_downward_rounded,
                              onTap: onViewWork,
                            ),
                            _OutlineButton(
                              label: 'Download CV',
                              icon: Icons.download_rounded,
                              onTap: () => launchUrl(
                                Uri.parse(PortfolioData.cvUrl),
                                mode: LaunchMode.externalApplication,
                              ),
                            ),
                          ],
                        )
                            .animate()
                            .fadeIn(delay: 1100.ms, duration: 600.ms)
                            .slideY(begin: 0.2, end: 0),

                        const SizedBox(height: 48),

                        // Social links
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8, // horizontal space between items
                          runSpacing: 8, // vertical space between lines

                          children: [
                            const _SocialBtn(
                              icon: FontAwesomeIcons.github,
                              label: 'GitHub',
                              url: PortfolioData.github,
                            ),
                            _socialDivider(),
                            const _SocialBtn(
                              icon: FontAwesomeIcons.linkedin,
                              label: 'LinkedIn',
                              url: PortfolioData.linkedin,
                            ),
                            _socialDivider(),
                            const _SocialBtnEmail(
                              icon: FontAwesomeIcons.envelope,
                              label: 'Email',
                            ),
                            _socialDivider(),
                            const _SocialBtn(
                              icon: FontAwesomeIcons.xTwitter,
                              label: 'Twitter',
                              url: PortfolioData.xTwitter,
                            ),
                            _socialDivider(),
                            const _SocialBtn(
                              icon: FontAwesomeIcons.instagram,
                              label: 'Instagram',
                              url: PortfolioData.instagram,
                            ),
                            _socialDivider(),
                            const _SocialBtn(
                              icon: FontAwesomeIcons.facebook,
                              label: 'Facebook',
                              url: PortfolioData.facebook,
                            ),
                          ],
                        ).animate().fadeIn(delay: 1300.ms, duration: 600.ms),
                      ],
                    ),
                  ),
                ),
              ),

              // Scroll indicator
              Positioned(
                bottom: 32,
                left: 0,
                right: 0,
                child: Center(
                  child: _ScrollIndicator(onTap: onViewWork),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAvailableBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primaryGlow,
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
          )
              .animate(onPlay: (c) => c.repeat())
              .scaleXY(end: 1.4, duration: 800.ms, curve: Curves.easeInOut)
              .then()
              .scaleXY(end: 1.0, duration: 800.ms, curve: Curves.easeInOut),
          const SizedBox(width: 8),
          Text(
            'Available for opportunities',
            style: AppTextStyles.label(fontSize: 13).copyWith(
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _socialDivider() {
    return Container(
      width: 1,
      height: 20,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      color: AppColors.border,
    );
  }
}

// ── Particle Background ───────────────────────────────────────────────────────

class _ParticleBackground extends StatefulWidget {
  const _ParticleBackground();
  @override
  State<_ParticleBackground> createState() => _ParticleBackgroundState();
}

class _ParticleBackgroundState extends State<_ParticleBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<_Particle> _particles;

  @override
  void initState() {
    super.initState();
    _particles = List.generate(60, (_) => _Particle.random());
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => CustomPaint(
        painter: _ParticlePainter(_particles, _controller.value),
      ),
    );
  }
}

class _Particle {
  double x, y, radius, speed, angle;
  double opacity;

  _Particle({
    required this.x,
    required this.y,
    required this.radius,
    required this.speed,
    required this.angle,
    required this.opacity,
  });

  factory _Particle.random() {
    final rng = math.Random();
    return _Particle(
      x: rng.nextDouble(),
      y: rng.nextDouble(),
      radius: rng.nextDouble() * 2 + 0.5,
      speed: rng.nextDouble() * 0.003 + 0.001,
      angle: rng.nextDouble() * math.pi * 2,
      opacity: rng.nextDouble() * 0.4 + 0.1,
    );
  }
}

class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  final double t;

  _ParticlePainter(this.particles, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    for (final p in particles) {
      final x = (p.x + math.cos(p.angle + t * math.pi * 2) * p.speed * 10) %
          1.0 *
          size.width;
      final y = (p.y + math.sin(p.angle + t * math.pi * 2) * p.speed * 10) %
          1.0 *
          size.height;

      paint.color = AppColors.primary.withValues(alpha: p.opacity * 0.6);
      canvas.drawCircle(Offset(x, y), p.radius, paint);
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) => true;
}

// ── Buttons ───────────────────────────────────────────────────────────────────

class _PrimaryButton extends StatefulWidget {
  const _PrimaryButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  State<_PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<_PrimaryButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(10),
            boxShadow: _hovered ? AppColors.primaryShadow : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: AppTextStyles.button().copyWith(color: Colors.white),
              ),
              const SizedBox(width: 8),
              Icon(widget.icon, color: Colors.white, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _OutlineButton extends StatefulWidget {
  const _OutlineButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  State<_OutlineButton> createState() => _OutlineButtonState();
}

class _OutlineButtonState extends State<_OutlineButton> {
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
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
          decoration: BoxDecoration(
            color: _hovered
                ? AppColors.primary.withValues(alpha: 0.1)
                : Colors.transparent,
            border: Border.all(color: AppColors.primary),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style:
                    AppTextStyles.button().copyWith(color: AppColors.primary),
              ),
              const SizedBox(width: 8),
              Icon(widget.icon, color: AppColors.primary, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialBtn extends StatefulWidget {
  const _SocialBtn({
    required this.icon,
    required this.label,
    required this.url,
  });
  final IconData icon;
  final String label;
  final String url;

  @override
  State<_SocialBtn> createState() => _SocialBtnState();
}

class _SocialBtnState extends State<_SocialBtn> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => launchUrl(Uri.parse(widget.url)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(
              widget.icon,
              size: 16,
              color: _hovered ? AppColors.primary : AppColors.textMuted,
            ),
            const SizedBox(width: 6),
            Text(
              widget.label,
              style: AppTextStyles.label().copyWith(
                color: _hovered ? AppColors.primary : AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialBtnEmail extends StatefulWidget {
  const _SocialBtnEmail({
    required this.icon,
    required this.label,
  });
  final IconData icon;
  final String label;

  @override
  State<_SocialBtnEmail> createState() => _SocialBtnEmailState();
}

class _SocialBtnEmailState extends State<_SocialBtnEmail> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () async {
          // Open Gmail web compose with pre-filled fields
          const gmailUrl =
              'https://mail.google.com/mail/?view=cm&fs=1&to=${PortfolioData.email}';
          try {
            await launchUrl(
              Uri.parse(gmailUrl),
              mode: LaunchMode.externalApplication,
            );
          } catch (e) {
            debugPrint('Could not launch Gmail: $e');
          }
        },
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            FaIcon(
              widget.icon,
              size: 16,
              color: _hovered ? AppColors.primary : AppColors.textMuted,
            ),
            const SizedBox(width: 6),
            Text(
              widget.label,
              style: AppTextStyles.label().copyWith(
                color: _hovered ? AppColors.primary : AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Scroll indicator ─────────────────────────────────────────────────────────

class _ScrollIndicator extends StatefulWidget {
  const _ScrollIndicator({required this.onTap});
  final VoidCallback onTap;
  @override
  State<_ScrollIndicator> createState() => _ScrollIndicatorState();
}

class _ScrollIndicatorState extends State<_ScrollIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _c;
  late Animation<Offset> _anim;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat(reverse: true);
    _anim = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, 0.4),
    ).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Scroll down',
              style:
                  AppTextStyles.label().copyWith(color: AppColors.textMuted)),
          const SizedBox(height: 8),
          SlideTransition(
            position: _anim,
            child: const Icon(Icons.keyboard_arrow_down_rounded,
                color: AppColors.textMuted, size: 24),
          ),
        ],
      ),
    );
  }
}
