import 'package:flutter/material.dart';
import '../models/ad_case.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Element 5: The Recent Case Card widget.
/// Renders a diagnostic case item showing platform, last-updated time,
/// title, dynamic status badge, and an actionable bottom well.
class RecentCaseCard extends StatelessWidget {
  final AdCase adCase;
  final VoidCallback? onActionTap;

  const RecentCaseCard({
    super.key,
    required this.adCase,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest, // Pure white surface
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.subtleBorder),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A0B1C30),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Top Section: Metadata & Dynamic Status Pill
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${adCase.platform.toUpperCase()} • ${adCase.lastUpdatedText.toUpperCase()}',
                      style: AppTypography.labelSm.copyWith(
                        letterSpacing: 0.6,
                        color: AppColors.metadataText,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      adCase.title,
                      style: AppTypography.headlineSm.copyWith(
                        color: AppColors.onSurface,
                        letterSpacing: -0.2,
                        height: 1.25,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _buildStatusBadge(adCase.statusType, adCase.statusText),
            ],
          ),
          const SizedBox(height: 14),

          // 2. Bottom Section: Action Well
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    adCase.stepDescription,
                    style: AppTypography.bodySm.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                _buildActionButton(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the dynamic color-coded status badge
  Widget _buildStatusBadge(CaseStatusType type, String label) {
    Color bg;
    Color text;
    Widget leading;

    switch (type) {
      case CaseStatusType.inProgress:
        bg = AppColors.amberBadgeBg;
        text = AppColors.amberBadgeText;
        leading = Container(
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            color: AppColors.amberBadgeDot,
            shape: BoxShape.circle,
          ),
        );
        break;
      case CaseStatusType.readyToRun:
        bg = AppColors.emeraldBadgeBg;
        text = AppColors.emeraldBadgeText;
        leading = const Icon(
          Icons.task_alt_rounded,
          color: AppColors.emeraldBadgeIcon,
          size: 13,
        );
        break;
      case CaseStatusType.testRunning:
        bg = AppColors.slateBadgeBg;
        text = AppColors.slateBadgeText;
        leading = Container(
          width: 6,
          height: 6,
          decoration: const BoxDecoration(
            color: AppColors.slateBadgeDot,
            shape: BoxShape.circle,
          ),
        );
        break;
      case CaseStatusType.resultsSubmitted:
        bg = AppColors.surfaceContainer;
        text = AppColors.tertiary;
        leading = const Icon(
          Icons.check_circle_outline,
          color: AppColors.tertiary,
          size: 13,
        );
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(9999), // Fully rounded capsule
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          leading,
          const SizedBox(width: 5),
          Text(
            label,
            style: AppTypography.labelSm.copyWith(
              color: text,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.1,
            ),
          ),
        ],
      ),
    );
  }

  /// Builds the button inside the action well
  Widget _buildActionButton(BuildContext context) {
    final bool isPrimary = adCase.statusType == CaseStatusType.inProgress;

    return InkWell(
      onTap: onActionTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: isPrimary ? AppColors.primary : AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              adCase.actionLabel,
              style: AppTypography.labelMd.copyWith(
                color: isPrimary ? AppColors.onPrimary : AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (isPrimary) ...[
              const SizedBox(width: 4),
              const Icon(
                Icons.arrow_forward_rounded,
                color: AppColors.onPrimary,
                size: 14,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
