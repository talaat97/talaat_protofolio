// lib/sections/skills_section.dart
// Skills grouped by category with icon chips, scroll-triggered animation

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';
import '../core/widgets/animated_section.dart';
import '../core/widgets/responsive_builder.dart';
import '../core/widgets/section_title.dart';
import '../data/portfolio_data.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.background,
      padding: EdgeInsets.symmetric(
        horizontal: context.horizontalPadding,
        vertical: context.sectionPadding,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            children: [
              const AnimatedSection(
                child: SectionTitle(
                  label: '03 — Skills',
                  title: 'Tech Stack & Tools',
                  subtitle:
                      'Technologies I work with to build world-class applications.',
                ),
              ),
              const SizedBox(height: 60),
              ResponsiveBuilder(
                builder: (context, isMobile, isTablet, isDesktop) {
                  return Wrap(
                    spacing: 24,
                    runSpacing: 24,
                    alignment: WrapAlignment.center,
                    children: PortfolioData.skills.entries.map((entry) {
                      final index =
                          PortfolioData.skills.keys.toList().indexOf(entry.key);
                      return AnimatedSection(
                        delay: Duration(milliseconds: 100 * index),
                        child: _SkillCategory(
                          title: entry.key,
                          skills: entry.value,
                          width: isMobile
                              ? double.infinity
                              : isTablet
                                  ? (MediaQuery.of(context).size.width -
                                          context.horizontalPadding * 2 -
                                          24) /
                                      2
                                  : (1100 - 24 * 2) / 3,
                        ),
                      );
                    }).toList(),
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

// ── Skill Category Card ───────────────────────────────────────────────────────
class _SkillCategory extends StatelessWidget {
  const _SkillCategory({
    required this.title,
    required this.skills,
    required this.width,
  });

  final String title;
  final List<SkillModel> skills;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category header
          Row(
            children: [
              Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
              Text(title, style: AppTextStyles.h4()),
            ],
          ),
          const SizedBox(height: 20),
          // Skill chips
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: skills
                .asMap()
                .entries
                .map((e) => _SkillChip(skill: e.value, index: e.key))
                .toList(),
          ),
        ],
      ),
    );
  }
}

// ── Skill Chip ────────────────────────────────────────────────────────────────
class _SkillChip extends StatefulWidget {
  const _SkillChip({required this.skill, required this.index});
  final SkillModel skill;
  final int index;

  @override
  State<_SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<_SkillChip> {
  bool _hovered = false;

  // Map iconPath key → FontAwesome or Material icon
  IconData _getIcon(String key) {
    switch (key) {
      case 'github':
        return FontAwesomeIcons.github;
      case 'flutter':
      case 'dart':
        return Icons.flutter_dash;
      case 'firebase':
        return FontAwesomeIcons.fire;
      case 'android':
        return FontAwesomeIcons.android;
      case 'apple':
        return FontAwesomeIcons.apple;
      case 'git':
        return FontAwesomeIcons.gitAlt;
      case 'figma':
        return FontAwesomeIcons.a;
      case 'php':
        return FontAwesomeIcons.php;
      case 'Laravel':
        return FontAwesomeIcons.laravel;
      case 'html':
        return FontAwesomeIcons.html5;
      case 'mysql':
      case 'api':
        return Icons.storage_rounded;
      case 'vscode':
        return Icons.code_rounded;
      case 'antigravity':
        return FontAwesomeIcons.a;
      case 'postman':
        return Icons.send_rounded;
      case 'getx':
      case 'bloc':
      case 'provider':
        return Icons.developer_mode_rounded;
      case 'web':
        return Icons.web_rounded;

      default:
        return Icons.circle_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final icon = _getIcon(widget.skill.iconPath);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: _hovered
              ? AppColors.primary.withValues(alpha: 0.12)
              : AppColors.surfaceElevated,
          border: Border.all(
            color: _hovered
                ? AppColors.primary.withValues(alpha: 0.6)
                : AppColors.border,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 14,
              color: _hovered ? AppColors.primary : AppColors.textMuted,
            ),
            const SizedBox(width: 6),
            Text(
              widget.skill.name,
              style: AppTextStyles.chip().copyWith(
                color: _hovered ? AppColors.primary : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      )
          .animate(delay: Duration(milliseconds: 50 * widget.index))
          .fadeIn(duration: 400.ms)
          .slideX(begin: 0.1, end: 0),
    );
  }
}
