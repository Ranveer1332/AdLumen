import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Element 6: "New to AdLumen?" Guidance & Safety Card.
///
/// Provides plain-language reassurance to small business owners:
/// - Informs them where saved cases will appear.
/// - Clarifies that AdLumen avoids technical ad jargon.
/// - Reinforces that all test steps are safe and executed manually in Meta Ads Manager.
class NewUserGuidanceCard extends StatelessWidget {
  const NewUserGuidanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.surfaceContainerHigh,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Lightbulb icon in secondaryContainer + Title and Subtitle
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.secondaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.lightbulb_outline,
                  size: 22,
                  color: AppColors.onSecondaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'New to AdLumen?',
                      style: AppTypography.headlineSm.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Your saved diagnoses will appear here once started.',
                      style: AppTypography.bodySm.copyWith(
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Reassurance point 1: Plain language
          const _ReassurancePoint(
            icon: Icons.psychology_outlined,
            text:
                'AdLumen helps small business owners pinpoint causes without technical ad jargon.',
          ),
          const SizedBox(height: 8),

          // Reassurance point 2: Safe manual steps
          const _ReassurancePoint(
            icon: Icons.checklist_rounded,
            text:
                'You receive clear, safe manual test steps you can implement yourself in Ads Manager at your own pace.',
          ),
        ],
      ),
    );
  }
}

/// A compact row displaying a leading teal icon and a plain-language explanation bullet.
class _ReassurancePoint extends StatelessWidget {
  final IconData icon;
  final String text;

  const _ReassurancePoint({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: AppColors.primary,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: AppTypography.bodySm.copyWith(
              color: AppColors.onSurface,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
