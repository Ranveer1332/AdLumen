import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Element 3: The Hero Action Card (Guided Investigation).
/// Uses a rich teal gradient, ambient background motifs,
/// an uppercase badge, explanatory copy, and a prominent full-width action button.
class GuidedInvestigationCard extends StatelessWidget {
  final VoidCallback? onStartDiagnosis;

  const GuidedInvestigationCard({super.key, this.onStartDiagnosis});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            AppColors.primary, // Pine Teal (#005C55)
            AppColors.primaryContainer, // Sea Teal (#0F766E)
            AppColors.secondary, // Forest Teal (#006A61)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // 1. Ambient Background Decor: Soft blurred circle (Top Right)
            Positioned(
              right: -30,
              top: -30,
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.08),
                ),
              ),
            ),

            // 2. Ambient Background Decor: Faint watermark icon (Bottom Right)
            Positioned(
              right: 16,
              bottom: 12,
              child: Icon(
                Icons.insights_rounded,
                size: 96,
                color: Colors.white.withValues(alpha: 0.05),
              ),
            ),

            // 3. Foreground Content
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Badge pill: GUIDED INVESTIGATION
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(9999),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.25),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.auto_awesome,
                          color: Colors.white,
                          size: 13,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'GUIDED INVESTIGATION',
                          style: AppTypography.labelSm.copyWith(
                            color: Colors.white,
                            letterSpacing: 0.8,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Headline
                  const Text(
                    'Tell AdLumen what’s happening with your ads.',
                    style: TextStyle(
                      fontFamilyFallback: AppTypography.headingFontFamilies,
                      fontSize: 21,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      height: 1.25,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Description
                  Text(
                    'Tapping starts a new diagnosis chat to pinpoint changes in fatigue, audience reach, or creative performance.',
                    style: AppTypography.bodySm.copyWith(
                      color: AppColors.onPrimaryContainer.withValues(
                        alpha: 0.95,
                      ),
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Prominent Action Button
                  SizedBox(
                    width: double.infinity, // Full available card width
                    height: 48, // Touch-friendly 48px height
                    child: ElevatedButton.icon(
                      onPressed: onStartDiagnosis,
                      icon: const Icon(
                        Icons.chat_bubble_outline_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                      label: const Text(
                        'Start a Diagnosis',
                        style: TextStyle(
                          fontFamilyFallback: AppTypography.headingFontFamilies,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.surfaceContainerLowest,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
