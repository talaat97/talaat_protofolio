// lib/core/constants/text_styles.dart
// All typography using Google Fonts — Poppins headings, Inter body

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // ── Display / Hero ────────────────────────────────────────────
  static TextStyle heroName({double fontSize = 64}) => GoogleFonts.poppins(
        fontSize: fontSize,
        fontWeight: FontWeight.w800,
        color: AppColors.textPrimary,
        height: 1.1,
        letterSpacing: -1.5,
      );

  static TextStyle heroSubtitle({double fontSize = 28}) => GoogleFonts.poppins(
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        color: AppColors.primary,
        height: 1.3,
      );

  // ── Headings ──────────────────────────────────────────────────
  static TextStyle h1({double fontSize = 48}) => GoogleFonts.poppins(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        height: 1.2,
        letterSpacing: -0.5,
      );

  static TextStyle h2({double fontSize = 36}) => GoogleFonts.poppins(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        height: 1.25,
      );

  static TextStyle h3({double fontSize = 24}) => GoogleFonts.poppins(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.3,
      );

  static TextStyle h4({double fontSize = 18}) => GoogleFonts.poppins(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
        height: 1.4,
      );

  // ── Body ──────────────────────────────────────────────────────
  static TextStyle bodyLarge({double fontSize = 18}) => GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.7,
      );

  static TextStyle bodyMedium({double fontSize = 16}) => GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.6,
      );

  static TextStyle bodySmall({double fontSize = 14}) => GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.5,
      );

  // ── Labels / Chips ────────────────────────────────────────────
  static TextStyle label({double fontSize = 13}) => GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
        letterSpacing: 0.3,
      );

  static TextStyle chip({double fontSize = 12}) => GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
        letterSpacing: 0.2,
      );

  // ── Navigation ────────────────────────────────────────────────
  static TextStyle navLink({double fontSize = 15}) => GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: FontWeight.w500,
        color: AppColors.textSecondary,
        letterSpacing: 0.1,
      );

  // ── Button ────────────────────────────────────────────────────
  static TextStyle button({double fontSize = 15}) => GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      );

  // ── Quote ─────────────────────────────────────────────────────
  static TextStyle quote({double fontSize = 18}) => GoogleFonts.poppins(
        fontSize: fontSize,
        fontWeight: FontWeight.w400,
        fontStyle: FontStyle.italic,
        color: AppColors.textSecondary,
        height: 1.6,
      );

  // ── Section label ─────────────────────────────────────────────
  static TextStyle sectionLabel({double fontSize = 13}) => GoogleFonts.inter(
        fontSize: fontSize,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
        letterSpacing: 3.0,
      );
}
