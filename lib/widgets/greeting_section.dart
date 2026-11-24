import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Element 2: The Greeting & Trust Banner section.
/// Displays a personalized greeting with fallback, a verified shield icon,
/// an explanatory subtitle, and the calming trust banner pill.
class GreetingSection extends StatelessWidget {
  final String? userName;

  const GreetingSection({super.key, this.userName});

  @override
  Widget build(BuildContext context) {
    // 1. Fallback Logic: If userName is missing or blank, say "Good morning"
    final String greetingText =
        (userName != null && userName!.trim().isNotEmpty)
        ? 'Good morning, ${userName!.trim()}'
        : 'Good morning';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 2. Top Row: Greeting Title + Verified Shield Badge
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                greetingText,
                style: AppTypography.headlineLg.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primaryContainer.withValues(alpha: 0.15),
                ),
              ),
              child: const Center(
                child: Icon(
                  Icons.verified_user_outlined,
                  color: AppColors.primary,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),

        // 3. Subtitle
        Text(
          'Understand what changed in your ads.',
          style: AppTypography.bodyMd.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 10),

        // 4. Calming Trust Banner Pill Capsule
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.surfaceContainerLow,
            borderRadius: BorderRadius.circular(
              9999,
            ), // Fully rounded pill shape
            border: Border.all(
              color: AppColors.subtleBorder.withValues(alpha: 0.8),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min, // Hug the contents tightly
            children: [
              const Icon(
                Icons.auto_awesome,
                color: AppColors.primary,
                size: 14,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  'Self-guided diagnostics • No automated ad changes',
                  style: AppTypography.labelSm.copyWith(
                    color: AppColors.onSurfaceVariant,
                    letterSpacing: 0.1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
