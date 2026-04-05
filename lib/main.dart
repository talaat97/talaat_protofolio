// lib/main.dart
// ─────────────────────────────────────────────────────────────────────────────
// Root app — single-page portfolio with ScrollController + GlobalKey navigation
// ─────────────────────────────────────────────────────────────────────────────

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'core/constants/colors.dart';
import 'sections/nav_bar.dart';
import 'sections/hero_section.dart';
import 'sections/about_section.dart';
import 'sections/skills_section.dart';
import 'sections/projects_section.dart';
import 'sections/timeline_section.dart';
import 'sections/testimonials_section.dart';
import 'sections/contact_section.dart';
import 'sections/footer_section.dart';

void main() {
  // Animate package global settings
  Animate.restartOnHotReload = true;
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Talaat Abazaa — Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.primary,
          surface: AppColors.surface,
        ),
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: AppColors.primary,
          selectionColor: AppColors.primaryGlow,
          selectionHandleColor: AppColors.primary,
        ),
        scrollbarTheme: ScrollbarThemeData(
          thumbColor: WidgetStateProperty.all(
            AppColors.primary.withValues(alpha: 0.3),
          ),
        ),
      ),
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  // ── Scroll infrastructure ─────────────────────────────────────
  final _scrollController = ScrollController();

  // GlobalKeys for each section — used for anchor navigation
  final _heroKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _experienceKey = GlobalKey();
  final _testimonialsKey = GlobalKey();
  final _contactKey = GlobalKey();

  // ── Navigation ────────────────────────────────────────────────
  void _scrollTo(String section) {
    GlobalKey? key;
    switch (section) {
      case 'hero':
        key = _heroKey;
        break;
      case 'about':
        key = _aboutKey;
        break;
      case 'skills':
        key = _skillsKey;
        break;
      case 'projects':
        key = _projectsKey;
        break;
      case 'experience':
        key = _experienceKey;
        break;
      case 'testimonials':
        key = _testimonialsKey;
        break;
      case 'contact':
        key = _contactKey;
        break;
    }

    if (key?.currentContext != null) {
      Scrollable.ensureVisible(
        key!.currentContext!,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      endDrawer: PortfolioDrawer(onNavTap: _scrollTo),
      body: Stack(
        children: [
          // ── Scrollable body ──────────────────────────────────
          CustomScrollView(
            controller: _scrollController,
            slivers: [
              // Extra space reserved for the fixed NavBar
              const SliverToBoxAdapter(
                child: SizedBox(height: 0),
              ),

              // 1. Hero
              SliverToBoxAdapter(
                child: HeroSection(
                  key: _heroKey,
                  onViewWork: () => _scrollTo('projects'),
                ),
              ),

              // 2. About
              SliverToBoxAdapter(
                child: AboutSection(key: _aboutKey),
              ),

              // 3. Skills
              SliverToBoxAdapter(
                child: SkillsSection(key: _skillsKey),
              ),

              // 4. Projects
              SliverToBoxAdapter(
                child: ProjectsSection(key: _projectsKey),
              ),

              // 5. Experience / Timeline
              SliverToBoxAdapter(
                child: TimelineSection(key: _experienceKey),
              ),

              // 6. Testimonials
              SliverToBoxAdapter(
                child: TestimonialsSection(key: _testimonialsKey),
              ),

              // 7. Contact
              SliverToBoxAdapter(
                child: ContactSection(key: _contactKey),
              ),

              // 8. Footer
              SliverToBoxAdapter(
                child: FooterSection(onNavTap: _scrollTo),
              ),
            ],
          ),

          // ── Fixed NavBar overlay ──────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: NavBar(
              onNavTap: _scrollTo,
              scrollController: _scrollController,
            ),
          ),
        ],
      ),

      // Back-to-top FAB
      floatingActionButton: _BackToTopButton(
        scrollController: _scrollController,
        onTap: () => _scrollTo('hero'),
      ),
    );
  }
}

// ── Back-to-top FAB ───────────────────────────────────────────────────────────
class _BackToTopButton extends StatefulWidget {
  const _BackToTopButton({
    required this.scrollController,
    required this.onTap,
  });
  final ScrollController scrollController;
  final VoidCallback onTap;

  @override
  State<_BackToTopButton> createState() => _BackToTopButtonState();
}

class _BackToTopButtonState extends State<_BackToTopButton>
    with SingleTickerProviderStateMixin {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final shouldShow = widget.scrollController.offset > 400;
    if (shouldShow != _visible) {
      setState(() => _visible = shouldShow);
    }
  }

  @override
  void dispose() {
    widget.scrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _visible ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      child: AnimatedOpacity(
        opacity: _visible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 250),
        child: FloatingActionButton(
          onPressed: widget.onTap,
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.primary,
          tooltip: 'Back to top',
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: AppColors.border),
          ),
          child: const Icon(Icons.keyboard_arrow_up_rounded),
        ),
      ),
    );
  }
}
