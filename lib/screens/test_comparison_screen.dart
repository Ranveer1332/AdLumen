import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/history/presentation/bloc/history_bloc.dart';
import '../features/history/presentation/bloc/history_event.dart';
import '../models/ad_case.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Screen 5: Test Results Comparison Screen.
/// Performs deterministic arithmetic (no AI math hallucination) to compare
/// baseline performance vs. test performance and formulate a next step.
class TestComparisonScreen extends StatelessWidget {
  final String caseTitle;
  final double baselineSpend;
  final int baselineConversions;
  final double testSpend;
  final int testConversions;
  final String completionStatus;
  final String? userNotes;
  final VoidCallback? onSaveOutcome;

  const TestComparisonScreen({
    super.key,
    required this.caseTitle,
    required this.baselineSpend,
    required this.baselineConversions,
    required this.testSpend,
    required this.testConversions,
    required this.completionStatus,
    this.userNotes,
    this.onSaveOutcome,
  });

  @override
  Widget build(BuildContext context) {
    // 100% Deterministic Dart Math
    final baselineCpa = baselineConversions > 0
        ? baselineSpend / baselineConversions
        : baselineSpend;
    final testCpa = testConversions > 0
        ? testSpend / testConversions
        : testSpend;

    final isWinner = testCpa < baselineCpa;
    final pctImprovement = baselineCpa > 0
        ? (((baselineCpa - testCpa) / baselineCpa) * 100).abs()
        : 0.0;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: AppColors.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Test Outcome Report',
              style: AppTypography.headlineSm.copyWith(
                color: AppColors.onSurface,
              ),
            ),
            Text(
              caseTitle,
              style: AppTypography.labelSm.copyWith(
                color: AppColors.metadataText,
              ),
            ),
          ],
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(
            height: 1,
            thickness: 1,
            color: AppColors.subtleBorder,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section 1: The Verdict Banner
              _buildVerdictBanner(
                isWinner: isWinner,
                pctImprovement: pctImprovement,
                baselineCpa: baselineCpa,
                testCpa: testCpa,
              ),
              const SizedBox(height: 24),

              // Section 2: Side-by-Side Comparison Metric Cards
              _buildComparisonMetrics(
                baselineCpa: baselineCpa,
                testCpa: testCpa,
                isWinner: isWinner,
              ),
              const SizedBox(height: 24),

              // Section 3: Next Recommended Step for Meta Ads Manager
              _buildNextStepGuidance(isWinner: isWinner),
              const SizedBox(height: 32),

              // Action Buttons
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () {
                    final verdict = isWinner
                        ? 'CPA reduced ${pctImprovement.toStringAsFixed(1)}% (₹${baselineCpa.toStringAsFixed(0)} → ₹${testCpa.toStringAsFixed(0)})'
                        : 'Higher CPA observed (₹${baselineCpa.toStringAsFixed(0)} → ₹${testCpa.toStringAsFixed(0)})';

                    try {
                      context.read<HistoryBloc>().add(
                        SaveCaseEvent(
                          AdCase(
                            id: 'outcome-${caseTitle.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-')}',
                            title: caseTitle,
                            platform: 'Meta Ads',
                            lastUpdatedText: 'Just now',
                            statusText: 'Results submitted',
                            statusType: CaseStatusType.resultsSubmitted,
                            stepDescription: 'Outcome recorded: $verdict',
                            actionLabel: 'View test results',
                            actionType: CaseActionType.viewTestResults,
                            isSamplePreview: false,
                          ),
                        ),
                      );
                    } catch (_) {
                      // Allows rendering standalone in isolated tests without HistoryBloc.
                    }

                    onSaveOutcome?.call();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Test results recorded in History!'),
                        backgroundColor: AppColors.primary,
                        duration: Duration(seconds: 2),
                      ),
                    );
                    // Return all the way to Home/History
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  icon: const Icon(
                    Icons.check_circle_outline_rounded,
                    size: 20,
                  ),
                  label: Text(
                    'Save Outcome & Mark Case Complete',
                    style: AppTypography.labelLg.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.onSurfaceVariant,
                    side: const BorderSide(color: AppColors.subtleBorder),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    'Edit Test Numbers',
                    style: AppTypography.labelMd.copyWith(
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVerdictBanner({
    required bool isWinner,
    required double pctImprovement,
    required double baselineCpa,
    required double testCpa,
  }) {
    final bgColor = isWinner
        ? AppColors.emeraldBadgeBg
        : AppColors.amberBadgeBg;
    final textColor = isWinner
        ? AppColors.emeraldBadgeText
        : AppColors.amberBadgeText;
    final icon = isWinner ? Icons.trending_down_rounded : Icons.info_outline;
    final verdictTitle = isWinner
        ? 'Winning Test: CPA Reduced by ${pctImprovement.toStringAsFixed(1)}%'
        : 'Inconclusive / Higher CPA Detected';

    final verdictSubtitle = isWinner
        ? 'Your 1-variable test successfully dropped CPA from ₹${baselineCpa.toStringAsFixed(2)} to ₹${testCpa.toStringAsFixed(2)}. The diagnosis hypothesis is supported.'
        : 'The test variable resulted in higher cost per lead (₹${testCpa.toStringAsFixed(2)} vs ₹${baselineCpa.toStringAsFixed(2)}). The tested hypothesis was not the primary cause.';

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isWinner
              ? AppColors.emeraldBadgeIcon.withValues(alpha: 0.3)
              : AppColors.amberBadgeDot.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: textColor, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  verdictTitle,
                  style: AppTypography.headlineSm.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            verdictSubtitle,
            style: AppTypography.bodySm.copyWith(
              color: textColor.withValues(alpha: 0.9),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildComparisonMetrics({
    required double baselineCpa,
    required double testCpa,
    required bool isWinner,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.subtleBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Side-by-Side Performance',
            style: AppTypography.headlineSm.copyWith(
              color: AppColors.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              // Baseline Column
              Expanded(
                child: _buildMetricColumn(
                  label: 'ORIGINAL (BASELINE)',
                  spend: baselineSpend,
                  conversions: baselineConversions,
                  cpa: baselineCpa,
                  isHighlighted: false,
                ),
              ),
              // Arrow divider
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: AppColors.metadataText,
                  size: 20,
                ),
              ),
              // Test Column
              Expanded(
                child: _buildMetricColumn(
                  label: 'TEST AD SET',
                  spend: testSpend,
                  conversions: testConversions,
                  cpa: testCpa,
                  isHighlighted: isWinner,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricColumn({
    required String label,
    required double spend,
    required int conversions,
    required double cpa,
    required bool isHighlighted,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isHighlighted
            ? AppColors.surfaceContainerLow
            : AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isHighlighted ? AppColors.primary : AppColors.subtleBorder,
          width: isHighlighted ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTypography.labelSm.copyWith(
              color: isHighlighted ? AppColors.primary : AppColors.metadataText,
              fontWeight: FontWeight.w700,
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '₹${cpa.toStringAsFixed(2)}',
            style: AppTypography.headlineMd.copyWith(
              color: isHighlighted ? AppColors.primary : AppColors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            'Cost per result',
            style: AppTypography.bodySm.copyWith(
              color: AppColors.metadataText,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: AppColors.subtleBorder),
          const SizedBox(height: 8),
          Text(
            'Spend: ₹${spend.toStringAsFixed(2)}',
            style: AppTypography.bodySm.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          Text(
            'Results: $conversions',
            style: AppTypography.bodySm.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextStepGuidance({required bool isWinner}) {
    final title = isWinner
        ? 'What to do in Meta Ads Manager next:'
        : 'Next diagnostic step:';
    final action = isWinner
        ? '1. Pause the original ad set.\n2. Scale the winning duplicate ad set by +20% daily budget.\n3. Do not introduce new edits for 72 hours while scaling.'
        : '1. Pause the test ad set to prevent wasted ad spend.\n2. The issue may be audience overlap or creative angle rather than placement.\n3. Run a secondary investigation targeting broad vs interest audience.';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.surfaceContainerHigh),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.lightbulb_outline,
                size: 20,
                color: AppColors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: AppTypography.labelLg.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            action,
            style: AppTypography.bodySm.copyWith(
              color: AppColors.onSurface,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
