import 'package:flutter/material.dart';

import '../features/diagnosis/domain/entities/diagnosis_hypothesis.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'diagnosis_result_screen.dart';

/// Screen 2: Guided Diagnosis Questionnaire Screen.
/// Collects plain-language ad performance symptoms from small business owners.
class DiagnosisQuestionScreen extends StatefulWidget {
  const DiagnosisQuestionScreen({super.key});

  @override
  State<DiagnosisQuestionScreen> createState() =>
      _DiagnosisQuestionScreenState();
}

class _DiagnosisQuestionScreenState extends State<DiagnosisQuestionScreen> {
  final _formKey = GlobalKey<FormState>();

  // Text Controllers
  late final TextEditingController _campaignNameController;
  late final TextEditingController _symptomsController;
  late final TextEditingController _prevCpaController;
  late final TextEditingController _currCpaController;

  // Multi-Select Sets for Placements and Common Symptoms
  final Set<String> _selectedPlatforms = {'All Placements'};
  final Set<String> _selectedSymptoms = {};

  final List<String> _platforms = const [
    'All Placements',
    'Instagram Reels',
    'Instagram Stories',
    'Instagram Feed'
        'Facebook Feed',
    'Facebook Reels',
    'Facebook Stories',
  ];

  // Quick symptom suggestion pills
  final List<String> _quickSymptoms = const [
    'CPA doubled suddenly',
    'Messages stopped coming',
    'High frequency / audience fatigue',
    'Changed video & results dropped',
    'High clicks but zero conversions',
  ];

  @override
  void initState() {
    super.initState();
    _campaignNameController = TextEditingController();
    _symptomsController = TextEditingController();
    _prevCpaController = TextEditingController();
    _currCpaController = TextEditingController();
  }

  @override
  void dispose() {
    _campaignNameController.dispose();
    _symptomsController.dispose();
    _prevCpaController.dispose();
    _currCpaController.dispose();
    super.dispose();
  }

  void _togglePlatform(String platform) {
    setState(() {
      if (platform == 'All Placements') {
        _selectedPlatforms.clear();
        _selectedPlatforms.add('All Placements');
      } else {
        _selectedPlatforms.remove('All Placements');
        if (_selectedPlatforms.contains(platform)) {
          // Keep at least one platform selected
          if (_selectedPlatforms.length > 1) {
            _selectedPlatforms.remove(platform);
          }
        } else {
          _selectedPlatforms.add(platform);
        }
      }
    });
  }

  void _toggleSymptom(String symptom) {
    setState(() {
      if (_selectedSymptoms.contains(symptom)) {
        _selectedSymptoms.remove(symptom);
      } else {
        _selectedSymptoms.add(symptom);
      }

      // Auto-combine selected symptoms into the text field cleanly
      if (_selectedSymptoms.isEmpty) {
        _symptomsController.text = '';
      } else {
        _symptomsController.text = _selectedSymptoms.join('. ');
      }
    });
  }

  void _submitDiagnosis() {
    if (_formKey.currentState?.validate() ?? false) {
      final campaignName = _campaignNameController.text.trim();
      final symptoms = _symptomsController.text.trim();
      final prevCpa = double.tryParse(_prevCpaController.text.trim());
      final currCpa = double.tryParse(_currCpaController.text.trim());

      final platformsText = _selectedPlatforms.join(', ');

      // Formulate realistic plain-language hypothesis based on input
      String hypothesisTitle = 'Audience Saturation & Creative Fatigue';
      String testPlanAction = 'Swap to fresh video hook or image variant';
      String observationText =
          'Your ad in $platformsText shows clear patterns of creative saturation. When the same audience sees your creative too many times without a fresh visual angle, click-through rates drop and CPA spikes.';

      if (symptoms.toLowerCase().contains('message')) {
        hypothesisTitle = 'Destination Messaging Drop-off';
        testPlanAction = 'Test Instagram Direct vs WhatsApp destination';
        observationText =
            'Messages dropped significantly. In $platformsText, messaging campaigns often falter when the instant greeting prompt is confusing or the messaging destination is not responsive.';
      } else if (prevCpa != null && currCpa != null && currCpa > prevCpa) {
        final pct = (((currCpa - prevCpa) / prevCpa) * 100).round();
        hypothesisTitle = 'Delivery Shock after Budget Shift';
        testPlanAction = 'Stabilize daily budget at incremental +15% step';
        observationText =
            'CPA increased by ~$pct% (from \$$prevCpa to \$$currCpa). Increasing spend too fast resets Meta\'s learning phase, causing temporary delivery instability.';
      }

      final generatedHypothesis = DiagnosisHypothesis(
        id: 'diag-${DateTime.now().millisecondsSinceEpoch}',
        hypothesis: hypothesisTitle,
        confidence: 'High',
        observation: observationText,
        testPlan: testPlanAction,
        testDuration: '48 to 72 hours',
        recommendedBudget: '\$10.00 - \$15.00 / day',
      );

      // Slide open Screen 3: Diagnosis Result & Test Plan!
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DiagnosisResultScreen(
            campaignName: campaignName,
            platformsText: platformsText,
            hypothesis: generatedHypothesis,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: AppColors.onSurface,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New Investigation',
              style: AppTypography.headlineSm.copyWith(
                color: AppColors.onSurface,
              ),
            ),
            Text(
              'Step 1 of 2: Ad Symptoms',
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
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Callout
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.surfaceContainerHigh),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.secondaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.psychology_outlined,
                          size: 20,
                          color: AppColors.onSecondaryContainer,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'No technical ad jargon required. Describe what happened in your own words.',
                          style: AppTypography.bodySm.copyWith(
                            color: AppColors.onSurface,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Question 1: Campaign Name
                Text(
                  '1. What is the name of this ad campaign?',
                  style: AppTypography.headlineSm.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _campaignNameController,
                  style: AppTypography.bodyMd.copyWith(
                    color: AppColors.onSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: 'e.g. Summer Promo Video or Retargeting Ad #2',
                    hintStyle: AppTypography.bodyMd.copyWith(
                      color: AppColors.metadataText,
                    ),
                    filled: true,
                    fillColor: AppColors.surfaceContainerLowest,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.subtleBorder,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.subtleBorder,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter an ad or campaign name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // Question 2: Ad Placement Platform (Multi-Select)
                Row(
                  children: [
                    Text(
                      '2. Where is this ad running?',
                      style: AppTypography.headlineSm.copyWith(
                        color: AppColors.onSurface,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '(Select all that apply)',
                      style: AppTypography.bodySm.copyWith(
                        color: AppColors.metadataText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _platforms.map((platform) {
                    final isSelected = _selectedPlatforms.contains(platform);
                    return FilterChip(
                      label: Text(platform),
                      selected: isSelected,
                      onSelected: (_) => _togglePlatform(platform),
                      selectedColor: AppColors.primary,
                      checkmarkColor: Colors.white,
                      labelStyle: AppTypography.labelMd.copyWith(
                        color: isSelected ? Colors.white : AppColors.onSurface,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                      ),
                      backgroundColor: AppColors.surfaceContainerLowest,
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.subtleBorder,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      showCheckmark: isSelected,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),

                // Question 3: Symptom Description (Multi-Select Suggestions)
                Text(
                  '3. What performance change did you notice?',
                  style: AppTypography.headlineSm.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 8),

                // Quick symptom suggestion pills (Multi-Select)
                Text(
                  'Select all issues that apply (or type below):',
                  style: AppTypography.labelSm.copyWith(
                    color: AppColors.metadataText,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: _quickSymptoms.map((qs) {
                    final isSelected = _selectedSymptoms.contains(qs);
                    return FilterChip(
                      label: Text(qs),
                      selected: isSelected,
                      onSelected: (_) => _toggleSymptom(qs),
                      selectedColor: AppColors.primaryContainer,
                      checkmarkColor: Colors.white,
                      labelStyle: AppTypography.bodySm.copyWith(
                        color: isSelected ? Colors.white : AppColors.primary,
                        fontSize: 11,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                      backgroundColor: AppColors.surfaceContainerLow,
                      side: BorderSide(
                        color: isSelected
                            ? AppColors.primaryContainer
                            : AppColors.surfaceContainerHigh,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      showCheckmark: isSelected,
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),

                TextFormField(
                  controller: _symptomsController,
                  maxLines: 4,
                  style: AppTypography.bodyMd.copyWith(
                    color: AppColors.onSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Describe what changed (e.g. "We increased the daily budget from ₹200 to ₹500 and our cost per message spiked, but link clicks stayed the same.")',
                    hintStyle: AppTypography.bodyMd.copyWith(
                      color: AppColors.metadataText,
                    ),
                    filled: true,
                    fillColor: AppColors.surfaceContainerLowest,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.subtleBorder,
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.subtleBorder,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: AppColors.primary,
                        width: 1.5,
                      ),
                    ),
                    contentPadding: const EdgeInsets.all(16),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().length < 8) {
                      return 'Please provide a bit more detail about what happened (at least 8 characters)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),

                // Question 4: Optional CPA Metrics
                Text(
                  '4. Metrics comparison (Optional)',
                  style: AppTypography.headlineSm.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'If you know your approximate numbers, enter them below:',
                  style: AppTypography.bodySm.copyWith(
                    color: AppColors.metadataText,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Previous CPA', style: AppTypography.labelMd),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _prevCpaController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            style: AppTypography.bodyMd.copyWith(
                              color: AppColors.onSurface,
                            ),
                            decoration: InputDecoration(
                              prefixText: '₹ ',
                              hintText: '00.00',
                              filled: true,
                              fillColor: AppColors.surfaceContainerLowest,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: AppColors.subtleBorder,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: AppColors.subtleBorder,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Current / Spike CPA',
                            style: AppTypography.labelMd,
                          ),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _currCpaController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            style: AppTypography.bodyMd.copyWith(
                              color: AppColors.onSurface,
                            ),
                            decoration: InputDecoration(
                              prefixText: '₹ ',
                              hintText: '00.00',
                              filled: true,
                              fillColor: AppColors.surfaceContainerLowest,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: AppColors.subtleBorder,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: AppColors.subtleBorder,
                                ),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),

                // Submit Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _submitDiagnosis,
                    icon: const Icon(Icons.auto_awesome, size: 20),
                    label: Text(
                      'Analyze with AdLumen',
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
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
