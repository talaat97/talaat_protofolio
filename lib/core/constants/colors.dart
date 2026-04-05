// lib/core/constants/colors.dart
// All color tokens for the portfolio — single source of truth

import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Backgrounds ──────────────────────────────────────────────
  static const Color background = Color(0xFF0A0A0F);
  static const Color surface = Color(0xFF12121A);
  static const Color surfaceElevated = Color(0xFF1A1A26);
  static const Color surfaceCard = Color(0xFF16161F);

  // ── Primary / Accent ─────────────────────────────────────────
  static const Color primary = Color(0xFF54C5F8); // Flutter blue
  static const Color primaryDark = Color(0xFF0288D1);
  static const Color primaryGlow = Color(0x2054C5F8); // glow overlay

  // ── Purple accent ─────────────────────────────────────────────
  static const Color purple = Color(0xFF9C6FFF);
  static const Color purpleGlow = Color(0x209C6FFF);

  // ── Text ──────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0C8);
  static const Color textMuted = Color(0xFF6B6B8A);
  static const Color textAccent = primary;

  // ── Borders ───────────────────────────────────────────────────
  static const Color border = Color(0xFF252535);
  static const Color borderHighlight = Color(0xFF54C5F8);

  // ── Gradients ─────────────────────────────────────────────────
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0A0A0F),
      Color(0xFF0D0D1A),
      Color(0xFF0A0A0F),
    ],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, purple],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1A1A26),
      Color(0xFF12121A),
    ],
  );

  // ── Shadows ───────────────────────────────────────────────────
  static List<BoxShadow> primaryShadow = [
    BoxShadow(
      color: primary.withValues(alpha: 0.25),
      blurRadius: 20,
      spreadRadius: 0,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.4),
      blurRadius: 24,
      spreadRadius: 0,
      offset: const Offset(0, 8),
    ),
  ];

  static List<BoxShadow> cardHoverShadow = [
    BoxShadow(
      color: primary.withValues(alpha: 0.15),
      blurRadius: 32,
      spreadRadius: 0,
      offset: const Offset(0, 12),
    ),
  ];
}
