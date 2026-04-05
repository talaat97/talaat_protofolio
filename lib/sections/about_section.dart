// lib/sections/about_section.dart
// Profile photo + bio paragraphs + stat cards + quote block

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';
import '../core/widgets/animated_section.dart';
import '../core/widgets/responsive_builder.dart';
import '../core/widgets/section_title.dart';
import '../data/portfolio_data.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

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
          constraints: const BoxConstraints(maxWidth: 1100),
          child: ResponsiveBuilder(
            builder: (context, isMobile, isTablet, isDesktop) {
              if (isDesktop) {
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left: photo + stats
                    const Expanded(flex: 2, child: _PhotoAndStats()),
                    const SizedBox(width: 80),
                    // Right: text content
                    Expanded(flex: 3, child: _TextContent()),
                  ],
                );
              }
              // Mobile / Tablet: stacked
              return Column(
                children: [
                  const _PhotoAndStats(),
                  const SizedBox(height: 48),
                  _TextContent(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

// ── Photo + Stats ─────────────────────────────────────────────────────────────
class _PhotoAndStats extends StatefulWidget {
  const _PhotoAndStats();

  @override
  State<_PhotoAndStats> createState() => _PhotoAndStatsState();
}

class _PhotoAndStatsState extends State<_PhotoAndStats> {
  bool _isHovering = false;

  void _showFullImage() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Semi-transparent backdrop
              Container(
                color: Colors.black.withValues(alpha: 0.7),
              ),
              // Image viewer with zoom
              SizedBox.expand(
                child: InteractiveViewer(
                  minScale: 1.0,
                  maxScale: 4.0,
                  child: Image.asset(
                    'assets/images/profile.jpeg',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              // Close button
              Positioned(
                top: 20,
                right: 20,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.6),
                      border: Border.all(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.close,
                      color: AppColors.primary,
                      size: 28,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSection(
      child: Column(
        children: [
          // Profile photo with glowing ring
          Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Glow ring
                Container(
                  width: 420,
                  height: 420,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const SweepGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.purple,
                        AppColors.primary,
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                ),
                // Inner background ring
                Container(
                  width: 412,
                  height: 412,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.surface,
                  ),
                ),
                // Photo with hover effect
                MouseRegion(
                  onEnter: (_) => setState(() => _isHovering = true),
                  onExit: (_) => setState(() => _isHovering = false),
                  child: GestureDetector(
                    onTap: _showFullImage,
                    child: ClipOval(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 400,
                            height: 400,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppColors.cardGradient,
                            ),
                            child: Image.asset(
                              'assets/images/profile.jpeg',
                              fit: BoxFit.cover,
                            ),
                          ),

                          // Hover overlay with "Show Image" text
                          AnimatedOpacity(
                            duration: const Duration(milliseconds: 200),
                            opacity: _isHovering ? 1 : 0,
                            child: Container(
                              width: 200,
                              height: 200,
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.zoom_in_rounded,
                                    color: Colors.white,
                                    size: 32,
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    "Show Image",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Flutter badge
                Positioned(
                  bottom: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.primaryDark],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: AppColors.primaryShadow,
                    ),
                    child: const Icon(Icons.flutter_dash,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // Stats grid
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.6,
            children:
                PortfolioData.stats.map((s) => _StatCard(stat: s)).toList(),
          ),
        ],
      ),
    );
  }
}

// ── Text Content ──────────────────────────────────────────────────────────────
class _TextContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return AnimatedSection(
      delay: const Duration(milliseconds: 200),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            label: '02 — About',
            title: 'Who Am I?',
            centered: false,
          ),
          const SizedBox(height: 32),

          Text(PortfolioData.aboutParagraph1,
              style: AppTextStyles.bodyMedium()),
          const SizedBox(height: 16),
          Text(PortfolioData.aboutParagraph2,
              style: AppTextStyles.bodyMedium()),
          const SizedBox(height: 16),
          Text(PortfolioData.aboutParagraph3,
              style: AppTextStyles.bodyMedium()),

          const SizedBox(height: 32),

          // Quote block
          Container(
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              gradient: AppColors.cardGradient,
              border: Border(
                left: BorderSide(color: AppColors.primary, width: 3),
              ),
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Text(
              PortfolioData.philosophyQuote,
              style: AppTextStyles.quote(),
            ),
          ),

          const SizedBox(height: 32),

          // Info row
          const Wrap(
            spacing: 24,
            runSpacing: 12,
            children: [
              _InfoItem(
                  icon: Icons.location_on_outlined,
                  text: PortfolioData.location),
              _InfoItem(icon: Icons.email_outlined, text: PortfolioData.email),
              _InfoItem(icon: Icons.phone_outlined, text: PortfolioData.phone),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Stat Card ─────────────────────────────────────────────────────────────────
class _StatCard extends StatefulWidget {
  const _StatCard({required this.stat});
  final StatModel stat;

  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _hovered
                ? AppColors.primary.withValues(alpha: 0.5)
                : AppColors.border,
          ),
          boxShadow: _hovered ? AppColors.cardHoverShadow : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ShaderMask(
              shaderCallback: (bounds) =>
                  AppColors.primaryGradient.createShader(bounds),
              child: Text(
                widget.stat.value,
                style: AppTextStyles.h2(fontSize: 28)
                    .copyWith(color: Colors.white),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.stat.label,
              style: AppTextStyles.bodySmall(),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ).animate(target: _hovered ? 1 : 0).scaleXY(end: 1.02, duration: 200.ms),
    );
  }
}

// ── Info Item ─────────────────────────────────────────────────────────────────
class _InfoItem extends StatelessWidget {
  const _InfoItem({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.primary, size: 16),
        const SizedBox(width: 6),
        Text(text, style: AppTextStyles.bodySmall()),
      ],
    );
  }
}
