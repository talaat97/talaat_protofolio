// lib/core/widgets/section_title.dart
// Reusable section header: accent line + uppercase label + large title + subtitle

import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    super.key,
    required this.label,
    required this.title,
    this.subtitle,
    this.centered = true,
  });

  final String label;   // e.g. "01 — ABOUT ME"
  final String title;   // large heading
  final String? subtitle;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        // Accent label row
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment:
              centered ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            Container(
              width: 24,
              height: 2,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              label.toUpperCase(),
              style: AppTextStyles.sectionLabel(),
            ),
            const SizedBox(width: 10),
            Container(
              width: 24,
              height: 2,
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Main title with gradient on last word
        Text(
          title,
          style: AppTextStyles.h2(),
          textAlign: centered ? TextAlign.center : TextAlign.left,
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 16),
          Text(
            subtitle!,
            style: AppTextStyles.bodyMedium(),
            textAlign: centered ? TextAlign.center : TextAlign.left,
          ),
        ],
      ],
    );
  }
}
