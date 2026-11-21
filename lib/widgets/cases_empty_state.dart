import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Clean empty-state widget shown when no diagnostic cases are present.
class CasesEmptyState extends StatelessWidget {
  final VoidCallback onStartDiagnosis;

  const CasesEmptyState({
    super.key,
    required this.onStartDiagnosis,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.subtleBorder),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              color: AppColors.surfaceContainerLow,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Icon(
                Icons.folder_open_rounded,
                color: AppColors.primary,
                size: 24,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'No saved diagnoses yet',
            style: AppTypography.headlineSm.copyWith(
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'When you describe an ad performance drop, your diagnostic cases, hypotheses, and test plans will appear here.',
            style: AppTypography.bodySm.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: onStartDiagnosis,
            icon: const Icon(
              Icons.add_rounded,
              color: AppColors.primary,
              size: 18,
            ),
            label: const Text(
              'Start your first diagnosis',
              style: TextStyle(
                fontFamilyFallback: AppTypography.headingFontFamilies,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: AppColors.primary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            ),
          ),
        ],
      ),
    );
  }
}
