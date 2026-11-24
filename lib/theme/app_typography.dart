import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Typography tokens derived from DESIGN.md.
/// Headers, metrics, and labels prioritize Plus Jakarta Sans.
/// Body copy and descriptions prioritize Inter.
///
/// System fallbacks ensure clean, dependable rendering on all devices
/// without requiring brittle network font dependencies.
class AppTypography {
  static const List<String> headingFontFamilies = [
    'Plus Jakarta Sans',
    '-apple-system',
    'BlinkMacSystemFont',
    'SF Pro Display',
    'Roboto',
    'sans-serif',
  ];

  static const List<String> bodyFontFamilies = [
    'Inter',
    '-apple-system',
    'BlinkMacSystemFont',
    'SF Pro Text',
    'Roboto',
    'sans-serif',
  ];

  static const TextStyle displayLg = TextStyle(
    fontFamilyFallback: headingFontFamilies,
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 40 / 32,
    letterSpacing: -0.64,
    color: AppColors.onSurface,
  );

  static const TextStyle displayLgMobile = TextStyle(
    fontFamilyFallback: headingFontFamilies,
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 34 / 26,
    letterSpacing: -0.39,
    color: AppColors.onSurface,
  );

  static const TextStyle headlineLg = TextStyle(
    fontFamilyFallback: headingFontFamilies,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 32 / 24,
    letterSpacing: -0.24,
    color: AppColors.onSurface,
  );

  static const TextStyle headlineMd = TextStyle(
    fontFamilyFallback: headingFontFamilies,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 28 / 20,
    letterSpacing: -0.1,
    color: AppColors.onSurface,
  );

  static const TextStyle headlineSm = TextStyle(
    fontFamilyFallback: headingFontFamilies,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 24 / 16,
    color: AppColors.onSurface,
  );

  static const TextStyle bodyLg = TextStyle(
    fontFamilyFallback: bodyFontFamilies,
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
    color: AppColors.onSurfaceVariant,
  );

  static const TextStyle bodyMd = TextStyle(
    fontFamilyFallback: bodyFontFamilies,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    color: AppColors.onSurfaceVariant,
  );

  static const TextStyle bodySm = TextStyle(
    fontFamilyFallback: bodyFontFamilies,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    color: AppColors.onSurfaceVariant,
  );

  static const TextStyle labelLg = TextStyle(
    fontFamilyFallback: headingFontFamilies,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    letterSpacing: 0.14,
    color: AppColors.onSurface,
  );

  static const TextStyle labelMd = TextStyle(
    fontFamilyFallback: headingFontFamilies,
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 0.24,
    color: AppColors.onSurface,
  );

  static const TextStyle labelSm = TextStyle(
    fontFamilyFallback: headingFontFamilies,
    fontSize: 10,
    fontWeight: FontWeight.w700,
    height: 14 / 10,
    letterSpacing: 0.4,
    color: AppColors.metadataText,
  );
}
