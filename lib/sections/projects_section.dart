// lib/sections/projects_section.dart
// Filterable project grid — 3 columns desktop, 2 tablet, 1 mobile
// Each card: screenshot, title, description, tech chips, GitHub/Demo buttons
// Hover effect: card lifts with glow shadow

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/constants/colors.dart';
import '../core/constants/dimensions.dart';
import '../core/constants/text_styles.dart';
import '../core/widgets/animated_section.dart';
import '../core/widgets/responsive_builder.dart';
import '../core/widgets/section_title.dart';
import '../data/portfolio_data.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  ProjectCategory _selected = ProjectCategory.all;

  List<ProjectModel> get _filtered => PortfolioData.projects
      .where((p) =>
          _selected == ProjectCategory.all || p.category == _selected)
      .toList();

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
          child: Column(
            children: [
              const AnimatedSection(
                child: SectionTitle(
                  label: '04 — Projects',
                  title: 'What I\'ve Built',
                  subtitle: 'A selection of projects I\'m proud of.',
                ),
              ),
              const SizedBox(height: 40),

              // Filter bar
              AnimatedSection(
                delay: const Duration(milliseconds: 200),
                child: _FilterBar(
                  selected: _selected,
                  onChanged: (c) => setState(() => _selected = c),
                ),
              ),

              const SizedBox(height: 40),

              // Project grid
              ResponsiveBuilder(
                builder: (context, isMobile, isTablet, isDesktop) {
                  final cols = isMobile ? 1 : isTablet ? 2 : 3;
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: _ProjectGrid(
                      key: ValueKey(_selected),
                      projects: _filtered,
                      columns: cols,
                    ),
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

// ── Filter Bar ────────────────────────────────────────────────────────────────
class _FilterBar extends StatelessWidget {
  const _FilterBar({required this.selected, required this.onChanged});

  final ProjectCategory selected;
  final void Function(ProjectCategory) onChanged;

  static const List<(ProjectCategory, String)> _filters = [
    (ProjectCategory.all, 'All'),
    (ProjectCategory.mobile, 'Mobile'),
    (ProjectCategory.web, 'Web'),
    (ProjectCategory.fullStack, 'Full Stack'),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: _filters
          .map((f) => _FilterChip(
                label: f.$2,
                selected: selected == f.$1,
                onTap: () => onChanged(f.$1),
              ))
          .toList(),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          gradient: selected ? AppColors.primaryGradient : null,
          color: selected ? null : AppColors.surfaceElevated,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(
            color: selected ? Colors.transparent : AppColors.border,
          ),
        ),
        child: Text(
          label,
          style: AppTextStyles.chip().copyWith(
            color: selected ? Colors.white : AppColors.textSecondary,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

// ── Project Grid ──────────────────────────────────────────────────────────────
class _ProjectGrid extends StatelessWidget {
  const _ProjectGrid({super.key, required this.projects, required this.columns});
  final List<ProjectModel> projects;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 20,
        mainAxisSpacing: 20,
        childAspectRatio: columns == 1 ? 1.4 : 0.78,
      ),
      itemCount: projects.length,
      itemBuilder: (context, i) => _ProjectCard(
        project: projects[i],
        index: i,
      ),
    );
  }
}

// ── Project Card ──────────────────────────────────────────────────────────────
class _ProjectCard extends StatefulWidget {
  const _ProjectCard({required this.project, required this.index});
  final ProjectModel project;
  final int index;

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  Color get _categoryColor {
    switch (widget.project.category) {
      case ProjectCategory.mobile:
        return AppColors.primary;
      case ProjectCategory.web:
        return AppColors.purple;
      case ProjectCategory.fullStack:
        return const Color(0xFF4CAF50);
      default:
        return AppColors.textMuted;
    }
  }

  String get _categoryLabel {
    switch (widget.project.category) {
      case ProjectCategory.mobile:
        return 'Mobile';
      case ProjectCategory.web:
        return 'Web';
      case ProjectCategory.fullStack:
        return 'Full Stack';
      default:
        return 'Other';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        transform: Matrix4.translationValues(0, _hovered ? -6 : 0, 0),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
          border: Border.all(
            color: _hovered
                ? AppColors.primary.withValues(alpha: 0.4)
                : AppColors.border,
          ),
          boxShadow:
              _hovered ? AppColors.cardHoverShadow : AppColors.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image area
            Expanded(
              flex: 5,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(AppDimensions.radiusLG),
                  topRight: Radius.circular(AppDimensions.radiusLG),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      widget.project.imageAsset,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              AppColors.surfaceElevated,
                              _categoryColor.withValues(alpha: 0.08),
                            ],
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            Icons.phone_android_rounded,
                            size: 48,
                            color: _categoryColor.withValues(alpha: 0.4),
                          ),
                        ),
                      ),
                    ),
                    // Category badge
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: _categoryColor.withValues(alpha: 0.15),
                          border: Border.all(
                              color: _categoryColor.withValues(alpha: 0.5)),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Text(
                          _categoryLabel,
                          style: AppTextStyles.chip(fontSize: 11)
                              .copyWith(color: _categoryColor),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Content area
            Expanded(
              flex: 6,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.project.title, style: AppTextStyles.h4()),
                    const SizedBox(height: 6),
                    Expanded(
                      child: Text(
                        widget.project.description,
                        style: AppTextStyles.bodySmall(),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Tech chips
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: widget.project.techStack
                          .take(4)
                          .map((t) => _TechChip(label: t))
                          .toList(),
                    ),
                    const SizedBox(height: 12),
                    // Action buttons
                    Row(
                      children: [
                        if (widget.project.githubUrl != null)
                          _ActionBtn(
                            icon: FontAwesomeIcons.github,
                            label: 'Code',
                            url: widget.project.githubUrl!,
                            primary: false,
                          ),
                        if (widget.project.githubUrl != null &&
                            (widget.project.liveUrl != null ||
                                widget.project.playStoreUrl != null))
                          const SizedBox(width: 8),
                        if (widget.project.liveUrl != null)
                          _ActionBtn(
                            icon: Icons.open_in_new_rounded,
                            label: 'Live',
                            url: widget.project.liveUrl!,
                            primary: true,
                          ),
                        if (widget.project.playStoreUrl != null)
                          _ActionBtn(
                            icon: FontAwesomeIcons.googlePlay,
                            label: 'Play Store',
                            url: widget.project.playStoreUrl!,
                            primary: true,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      )
          .animate(delay: Duration(milliseconds: 100 * widget.index))
          .fadeIn(duration: 500.ms)
          .slideY(begin: 0.2, end: 0),
    );
  }
}

class _TechChip extends StatelessWidget {
  const _TechChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Text(
        label,
        style: AppTextStyles.chip(fontSize: 11),
      ),
    );
  }
}

class _ActionBtn extends StatefulWidget {
  const _ActionBtn({
    required this.icon,
    required this.label,
    required this.url,
    required this.primary,
  });
  final IconData icon;
  final String label;
  final String url;
  final bool primary;

  @override
  State<_ActionBtn> createState() => _ActionBtnState();
}

class _ActionBtnState extends State<_ActionBtn> {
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
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            gradient: widget.primary && _hovered
                ? AppColors.primaryGradient
                : null,
            color: widget.primary
                ? (_hovered ? null : AppColors.primary.withValues(alpha: 0.1))
                : (_hovered
                    ? AppColors.surfaceElevated
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: widget.primary
                  ? AppColors.primary.withValues(alpha: 0.4)
                  : AppColors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon,
                size: 12,
                color: widget.primary ? AppColors.primary : AppColors.textMuted,
              ),
              const SizedBox(width: 5),
              Text(
                widget.label,
                style: AppTextStyles.chip(fontSize: 12).copyWith(
                  color:
                      widget.primary ? AppColors.primary : AppColors.textMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
