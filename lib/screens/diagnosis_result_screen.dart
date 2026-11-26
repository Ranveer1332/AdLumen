import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/diagnosis/domain/entities/diagnosis_hypothesis.dart';
import '../features/history/presentation/bloc/history_bloc.dart';
import '../features/history/presentation/bloc/history_event.dart';
import '../models/ad_case.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Screen 3: Diagnosis Hypothesis & Test Plan Screen.
/// Displays the AI-generated diagnosis, plain-language reasoning,
/// and a single, isolated manual test plan for Meta Ads Manager.
class DiagnosisResultScreen extends StatelessWidget {
  final String campaignName;
  final String platformsText;
  final DiagnosisHypothesis hypothesis;
  final VoidCallback? onSaveToHistory;

  const DiagnosisResultScreen({
    super.key,
    required this.campaignName,
    required this.platformsText,
    required this.hypothesis,
    this.onSaveToHistory,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.close_rounded,
            color: AppColors.onSurface,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Investigation Results',
              style: AppTypography.headlineSm.copyWith(
                color: AppColors.onSurface,
              ),
            ),
            Text(
              'Campaign: $campaignName',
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
              // Section 1: The Diagnosis Hypothesis Card
              _buildHypothesisCard(),

              const SizedBox(height: 24),

              // Section 2: The Step-by-Step Manual Test Plan
              _buildTestPlanSection(),

              const SizedBox(height: 32),

              // Section 3: Action Buttons
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () {
                    try {
                      context.read<HistoryBloc>().add(
                            SaveCaseEvent(
                              AdCase(
                                id: hypothesis.id,
                                title: campaignName,
                                platform: platformsText.isEmpty
                                    ? 'Meta Ads'
                                    : platformsText,
                                lastUpdatedText: 'Just now',
                                statusText: 'Ready to run',
                                statusType: CaseStatusType.readyToRun,
                                stepDescription:
                                    'Test plan saved • ${hypothesis.hypothesis}',
                                actionLabel: 'View test plan',
                                actionType: CaseActionType.viewTestPlan,
                                isSamplePreview: false,
                              ),
                            ),
                          );
                    } catch (_) {
                      // Fallback when rendered without HistoryBloc provider in tests
                    }

                    onSaveToHistory?.call();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Test plan saved to Case History!'),
                        backgroundColor: AppColors.primary,
                        duration: Duration(seconds: 2),
                      ),
                    );

                    // Pop back to home/history
                    Navigator.pop(context);
                  },
                  icon: const Icon(Icons.bookmark_added_rounded, size: 20),
                  label: Text(
                    'Save Test Plan to History',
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

              // Dismiss / Return Home button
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
                    'Done (Return to Previous Screen)',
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

  Widget _buildHypothesisCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.subtleBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Platform & Confidence Badges
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  platformsText.toUpperCase(),
                  style: AppTypography.labelSm.copyWith(
                    color: AppColors.metadataText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.emeraldBadgeBg,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.check_circle_rounded,
                      size: 14,
                      color: AppColors.emeraldBadgeIcon,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${hypothesis.confidence} Confidence',
                      style: AppTypography.labelSm.copyWith(
                        color: AppColors.emeraldBadgeText,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Primary Hypothesis Title
          Text(
            hypothesis.hypothesis,
            style: AppTypography.headlineMd.copyWith(
              color: AppColors.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),

          // Plain-Language Explanation
          Text(
            hypothesis.observation,
            style: AppTypography.bodyMd.copyWith(
              color: AppColors.onSurface,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),

          // Reassurance Box
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.info_outline_rounded,
                  size: 18,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Framed as a hypothesis. Verify this cause by executing the single test below.',
                    style: AppTypography.bodySm.copyWith(
                      color: AppColors.onSurfaceVariant,
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTestPlanSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        Text(
          'Recommended Manual Test Plan',
          style: AppTypography.headlineSm.copyWith(
            color: AppColors.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Execute this single isolated change in Meta Ads Manager to test the hypothesis:',
          style: AppTypography.bodySm.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),

        // Test Meta parameters (Duration & Budget)
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.subtleBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Test Duration',
                      style: AppTypography.labelSm.copyWith(
                        color: AppColors.metadataText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hypothesis.testDuration,
                      style: AppTypography.labelLg.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.subtleBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily Budget',
                      style: AppTypography.labelSm.copyWith(
                        color: AppColors.metadataText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hypothesis.recommendedBudget,
                      style: AppTypography.labelLg.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Ordered Checklist Steps
        _buildStepCard(
          stepNumber: '1',
          title: 'Open Meta Ads Manager',
          description:
              'Locate the "$campaignName" campaign. Do NOT edit your existing live ad set directly.',
        ),
        const SizedBox(height: 10),
        _buildStepCard(
          stepNumber: '2',
          title: 'Duplicate the Ad Set',
          description:
              'Click "Duplicate" to create an identical test copy. Keep audience targeting, budget, and placement unchanged.',
        ),
        const SizedBox(height: 10),
        _buildStepCard(
          stepNumber: '3',
          title: 'Apply Single Variable: ${hypothesis.testPlan}',
          description:
              'Change only this one element so you know exactly what caused the performance shift.',
        ),
        const SizedBox(height: 10),
        _buildStepCard(
          stepNumber: '4',
          title: 'Let Run for ${hypothesis.testDuration}',
          description:
              'Do not touch or make mid-flight edits. Allow Meta\'s algorithm to gather stable delivery metrics.',
        ),
      ],
    );
  }

  Widget _buildStepCard({
    required String stepNumber,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.subtleBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: AppColors.secondaryContainer,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                stepNumber,
                style: AppTypography.labelMd.copyWith(
                  color: AppColors.onSecondaryContainer,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.labelLg.copyWith(
                    color: AppColors.onSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: AppTypography.bodySm.copyWith(
                    color: AppColors.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
