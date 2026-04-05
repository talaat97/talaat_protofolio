// lib/sections/timeline_section.dart
// Vertical timeline for experience + education
// Desktop: alternating left/right | Mobile: single column

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../core/constants/colors.dart';
import '../core/constants/dimensions.dart';
import '../core/constants/text_styles.dart';
import '../core/widgets/animated_section.dart';
import '../core/widgets/responsive_builder.dart';
import '../core/widgets/section_title.dart';
import '../data/portfolio_data.dart';

class TimelineSection extends StatelessWidget {
  const TimelineSection({super.key});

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
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            children: [
              const AnimatedSection(
                child: SectionTitle(
                  label: '05 — Experience',
                  title: 'My Journey',
                  subtitle: 'Where I\'ve worked and what I\'ve learned.',
                ),
              ),
              const SizedBox(height: 60),
              ResponsiveBuilder(
                builder: (context, isMobile, isTablet, isDesktop) {
                  return Column(
                    children: PortfolioData.timeline
                        .asMap()
                        .entries
                        .map((e) => _TimelineItem(
                              entry: e.value,
                              index: e.key,
                              isDesktop: isDesktop,
                            ))
                        .toList(),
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

class _TimelineItem extends StatelessWidget {
  const _TimelineItem({
    required this.entry,
    required this.index,
    required this.isDesktop,
  });

  final ExperienceModel entry;
  final int index;
  final bool isDesktop;

  bool get _isLeft => index.isEven;
  bool get _isWork => entry.type == 'work';

  Color get _accentColor => _isWork ? AppColors.primary : AppColors.purple;

  @override
  Widget build(BuildContext context) {
    if (isDesktop) {
      return _DesktopTimelineItem(
        entry: entry,
        index: index,
        isLeft: _isLeft,
        accentColor: _accentColor,
      );
    }
    return _MobileTimelineItem(
      entry: entry,
      index: index,
      accentColor: _accentColor,
    );
  }
}

// ── Desktop alternating layout ─────────────────────────────────────────────────
class _DesktopTimelineItem extends StatelessWidget {
  const _DesktopTimelineItem({
    required this.entry,
    required this.index,
    required this.isLeft,
    required this.accentColor,
  });

  final ExperienceModel entry;
  final int index;
  final bool isLeft;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final card = AnimatedSection(
      delay: Duration(milliseconds: 150 * index),
      child: _TimelineCard(entry: entry, accentColor: accentColor),
    );
    final dot = _TimelineDot(accentColor: accentColor, emoji: entry.logo);
    const spacer = Expanded(child: SizedBox());

    return IntrinsicHeight(
      child: Row(
        children: [
          if (isLeft) ...[
            Expanded(child: card),
            const SizedBox(width: 24),
            dot,
            const SizedBox(width: 24),
            spacer,
          ] else ...[
            spacer,
            const SizedBox(width: 24),
            dot,
            const SizedBox(width: 24),
            Expanded(child: card),
          ],
        ],
      ),
    );
  }
}

// ── Mobile single column ──────────────────────────────────────────────────────
class _MobileTimelineItem extends StatelessWidget {
  const _MobileTimelineItem({
    required this.entry,
    required this.index,
    required this.accentColor,
  });

  final ExperienceModel entry;
  final int index;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // The vertical connecting line
        Positioned(
          left: 23, // centered inside the 48px dot
          top: 48, // starts immediately below the dot
          bottom: 0,
          width: AppDimensions.timelineLineWidth,
          child: Container(color: AppColors.border),
        ),
        // The content
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TimelineDot(accentColor: accentColor, emoji: entry.logo),
            const SizedBox(width: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: AnimatedSection(
                  delay: Duration(milliseconds: 150 * index),
                  child: _TimelineCard(entry: entry, accentColor: accentColor),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

// ── Timeline Dot ──────────────────────────────────────────────────────────────
class _TimelineDot extends StatelessWidget {
  const _TimelineDot({required this.accentColor, required this.emoji});
  final Color accentColor;
  final String emoji;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accentColor.withValues(alpha: 0.1),
            border: Border.all(color: accentColor, width: 2),
          ),
          child:
              Center(child: Text(emoji, style: const TextStyle(fontSize: 20))),
        ),
      ],
    );
  }
}

// ── Timeline Card ──────────────────────────────────────────────────────────────
class _TimelineCard extends StatefulWidget {
  const _TimelineCard({required this.entry, required this.accentColor});
  final ExperienceModel entry;
  final Color accentColor;

  @override
  State<_TimelineCard> createState() => _TimelineCardState();
}

class _TimelineCardState extends State<_TimelineCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: Container(
        margin: const EdgeInsets.only(bottom: 24),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
          border: Border.all(
            color: _expanded
                ? widget.accentColor.withValues(alpha: 0.5)
                : AppColors.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                Container(
                  width: 4,
                  height: 40,
                  decoration: BoxDecoration(
                    color: widget.accentColor,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(entry.role, style: AppTextStyles.h4()),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              entry.company,
                              style: AppTextStyles.bodySmall().copyWith(
                                color: widget.accentColor,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text('·',
                              style: AppTextStyles.bodySmall()
                                  .copyWith(color: AppColors.textMuted)),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              entry.period,
                              style: AppTextStyles.bodySmall(),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Icon(
                  _expanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: AppColors.textMuted,
                  size: 20,
                ),
              ],
            ),

            // Expanded bullet points
            AnimatedSize(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              child: _expanded
                  ? Padding(
                      padding: const EdgeInsets.only(top: 16),
                      child: Column(
                        children: entry.points
                            .map((p) => _BulletPoint(
                                text: p, color: widget.accentColor))
                            .toList(),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }

  ExperienceModel get entry => widget.entry;
}

class _BulletPoint extends StatelessWidget {
  const _BulletPoint({required this.text, required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.only(top: 7),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: AppTextStyles.bodySmall())),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.1, end: 0);
  }
}
