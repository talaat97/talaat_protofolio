// lib/sections/testimonials_section.dart
// Horizontal scroll on mobile, grid on desktop

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/constants/colors.dart';
import '../core/constants/dimensions.dart';
import '../core/constants/text_styles.dart';
import '../core/widgets/animated_section.dart';
import '../core/widgets/responsive_builder.dart';
import '../core/widgets/section_title.dart';
import '../data/portfolio_data.dart';

class TestimonialsSection extends StatefulWidget {
  const TestimonialsSection({super.key});

  @override
  State<TestimonialsSection> createState() => _TestimonialsSectionState();
}

class _TestimonialsSectionState extends State<TestimonialsSection> {
  late final PageController _pageController;
  Timer? _timer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.88);
    // Auto-advance every 4 seconds
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_pageController.hasClients) return;
      final next = (_currentPage + 1) % PortfolioData.testimonials.length;
      _pageController.animateToPage(
        next,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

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
                  label: '06 — Testimonials',
                  title: 'Kind Words',
                  subtitle:
                      'What clients and collaborators say about working with me.',
                ),
              ),
              const SizedBox(height: 60),
              ResponsiveBuilder(
                builder: (context, isMobile, isTablet, isDesktop) {
                  if (isMobile) {
                    // PageView carousel on mobile with auto-scroll
                    return Column(
                      children: [
                        SizedBox(
                          height: 260,
                          child: PageView.builder(
                            controller: _pageController,
                            itemCount: PortfolioData.testimonials.length,
                            onPageChanged: (i) =>
                                setState(() => _currentPage = i),
                            itemBuilder: (context, i) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: _TestimonialCard(
                                testimonial: PortfolioData.testimonials[i],
                                index: i,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Dots indicator
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            PortfolioData.testimonials.length,
                            (i) => AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              width: _currentPage == i ? 18 : 8,
                              height: 8,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                color: _currentPage == i
                                    ? AppColors.primary
                                    : AppColors.textMuted,
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                  // Grid on desktop/tablet
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isDesktop ? 3 : 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 1.2,
                    ),
                    itemCount: PortfolioData.testimonials.length,
                    itemBuilder: (context, i) => _TestimonialCard(
                      testimonial: PortfolioData.testimonials[i],
                      index: i,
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

class _TestimonialCard extends StatefulWidget {
  const _TestimonialCard({required this.testimonial, required this.index});
  final TestimonialModel testimonial;
  final int index;

  @override
  State<_TestimonialCard> createState() => _TestimonialCardState();
}

class _TestimonialCardState extends State<_TestimonialCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        transform: Matrix4.translationValues(0, _hovered ? -4 : 0, 0),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: AppColors.cardGradient,
          borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
          border: Border.all(
            color: _hovered
                ? AppColors.primary.withValues(alpha: 0.3)
                : AppColors.border,
          ),
          boxShadow:
              _hovered ? AppColors.cardHoverShadow : AppColors.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Quote icon
            const FaIcon(
              FontAwesomeIcons.quoteLeft,
              size: 20,
              color: AppColors.primary,
            ),
            const SizedBox(height: 16),
            // Quote text
            Expanded(
              child: Text(
                widget.testimonial.quote,
                style: AppTextStyles.bodySmall().copyWith(
                  fontStyle: FontStyle.italic,
                  height: 1.7,
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 5,
              ),
            ),
            const SizedBox(height: 16),
            // Star rating
            Row(
              children: List.generate(
                5,
                (_) => const Icon(Icons.star_rounded,
                    color: Color(0xFFFFBB00), size: 14),
              ),
            ),
            const SizedBox(height: 12),
            // Author
            Row(
              children: [
                // Avatar placeholder
                Container(
                  width: 36,
                  height: 36,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.primaryGradient,
                  ),
                  child: Center(
                    child: Text(
                      widget.testimonial.name[0],
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.testimonial.name,
                        style: AppTextStyles.label()
                            .copyWith(color: AppColors.textPrimary),
                      ),
                      Text(
                        '${widget.testimonial.role} — ${widget.testimonial.company}',
                        style: AppTextStyles.bodySmall(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      )
          .animate(delay: Duration(milliseconds: 150 * widget.index))
          .fadeIn(duration: 500.ms)
          .slideY(begin: 0.2, end: 0),
    );
  }
}
