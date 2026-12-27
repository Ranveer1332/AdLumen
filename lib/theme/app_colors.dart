import 'package:flutter/material.dart';

/// Design tokens derived from DESIGN.md (Luminous Clarity palette).
/// This centralizes all color definitions to ensure consistency and maintainability.
class AppColors {
  // Surface Architecture
  static const Color surface = Color(0xFFF8F9FF);
  static const Color surfaceDim = Color(0xFFCBDBF5);
  static const Color surfaceBright = Color(0xFFF8F9FF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFEFF4FF);
  static const Color surfaceContainer = Color(0xFFE5EEFF);
  static const Color surfaceContainerHigh = Color(0xFFDCE9FF);
  static const Color surfaceContainerHighest = Color(0xFFD3E4FE);

  // Typography & Content
  static const Color onSurface = Color(0xFF0B1C30);
  static const Color onSurfaceVariant = Color(0xFF3E4947);
  static const Color inverseSurface = Color(0xFF213145);
  static const Color inverseOnSurface = Color(0xFFEAF1FF);
  static const Color outline = Color(0xFF6E7977);
  static const Color outlineVariant = Color(0xFFBDC9C6);
  static const Color subtleBorder = Color(0xFFE2E8F0);
  static const Color metadataText = Color(0xFF64748B);

  // Action & Brand Accentuation (Pine Teal)
  static const Color primary = Color(0xFF005C55);
  static const Color primaryContainer = Color(0xFF0F766E);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFFA3FAEF);
  static const Color primaryFixed = Color(0xFF9CF2E8);

  // Secondary Accents (Sea Teal)
  static const Color secondary = Color(0xFF006A61);
  static const Color secondaryContainer = Color(0xFF86F2E4);
  static const Color onSecondaryContainer = Color(0xFF006F66);

  // Tertiary Tones
  static const Color tertiary = Color(0xFF475266);
  static const Color tertiaryContainer = Color(0xFF5F6A7F);
  static const Color onTertiaryContainer = Color(0xFFE2EBFF);

  // Semantic Diagnostic Badges
  // In Progress (Amber)
  static const Color amberBadgeBg = Color(0xFFFEF3C7);
  static const Color amberBadgeText = Color(0xFFB45309);
  static const Color amberBadgeDot = Color(0xFFD97706);

  // Ready to Run (Emerald)
  static const Color emeraldBadgeBg = Color(0xFFD1FAE5);
  static const Color emeraldBadgeText = Color(0xFF047857);
  static const Color emeraldBadgeIcon = Color(0xFF059669);

  // Test Running / Neutral (Slate)
  static const Color slateBadgeBg = Color(0xFFE2E8F0);
  static const Color slateBadgeText = Color(0xFF475569);
  static const Color slateBadgeDot = Color(0xFF0F766E);

  // Error & Alert
  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF410002);
}
