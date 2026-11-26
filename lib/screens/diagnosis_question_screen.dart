import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/diagnosis/data/repositories/diagnosis_repository_impl.dart';
import '../features/diagnosis/domain/repositories/diagnosis_repository.dart';
import '../features/diagnosis/presentation/bloc/diagnosis_bloc.dart';
import '../features/diagnosis/presentation/bloc/diagnosis_event.dart';
import '../features/diagnosis/presentation/bloc/diagnosis_state.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'diagnosis_result_screen.dart';

/// Screen 2: Guided Diagnosis Questionnaire Screen.
/// Collects plain-language ad performance symptoms from small business owners
/// and connects to the BLoC layer for AI-driven root cause diagnosis.
class DiagnosisQuestionScreen extends StatefulWidget {
  final IDiagnosisRepository? repository;
  final DiagnosisBloc? bloc;

  const DiagnosisQuestionScreen({
    super.key,
    this.repository,
    this.bloc,
  });

  @override
  State<DiagnosisQuestionScreen> createState() =>
      _DiagnosisQuestionScreenState();
}

class _DiagnosisQuestionScreenState extends State<DiagnosisQuestionScreen> {
  final _formKey = GlobalKey<FormState>();

  late final DiagnosisBloc _diagnosisBloc;
  bool _ownsBloc = false;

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
    'Instagram Feed',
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

    if (widget.bloc != null) {
      _diagnosisBloc = widget.bloc!;
      _ownsBloc = false;
    } else {
      _diagnosisBloc = DiagnosisBloc(
        repository: widget.repository ?? DiagnosisRepositoryImpl(),
      );
      _ownsBloc = true;
    }
  }

  @override
  void dispose() {
    _campaignNameController.dispose();
    _symptomsController.dispose();
    _prevCpaController.dispose();
    _currCpaController.dispose();
    if (_ownsBloc) {
      _diagnosisBloc.close();
    }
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
          _selectedPlatforms.remove(platform);
          if (_selectedPlatforms.isEmpty) {
            _selectedPlatforms.add('All Placements');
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

      // Clean Architecture: Delegate business logic to BLoC!
      _diagnosisBloc.add(
        SubmitDiagnosisEvent(
          adTitle: campaignName,
          platform: platformsText,
          symptomDescription: symptoms,
          previousCpa: prevCpa,
          currentCpa: currCpa,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _diagnosisBloc,
      child: BlocConsumer<DiagnosisBloc, DiagnosisState>(
        listener: (context, state) {
          if (state is DiagnosisSuccess) {
            // Slide open Screen 3: Diagnosis Result & Test Plan!
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DiagnosisResultScreen(
                  campaignName: state.campaignName,
                  platformsText: state.platformsText,
                  hypothesis: state.hypothesis,
                ),
              ),
            );
          } else if (state is DiagnosisFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state is DiagnosisLoading;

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
                                Icons.lightbulb_outline_rounded,
                                color: AppColors.primary,
                                size: 20,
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
                            selectedColor: AppColors.secondaryContainer,
                            backgroundColor: AppColors.surfaceContainerLowest,
                            labelStyle: AppTypography.bodySm.copyWith(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.onSurface,
                              fontWeight:
                                  isSelected ? FontWeight.w600 : FontWeight.w400,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.subtleBorder,
                              ),
                            ),
                            showCheckmark: false,
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 24),

                      // Question 3: Symptom Description
                      Text(
                        '3. What seems to be the problem?',
                        style: AppTypography.headlineSm.copyWith(
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Quick-select common issues, or write your own below:',
                        style: AppTypography.bodySm.copyWith(
                          color: AppColors.metadataText,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _quickSymptoms.map((symptom) {
                          final isSelected = _selectedSymptoms.contains(symptom);
                          return FilterChip(
                            label: Text(symptom),
                            selected: isSelected,
                            onSelected: (_) => _toggleSymptom(symptom),
                            selectedColor: AppColors.secondaryContainer,
                            backgroundColor: AppColors.surfaceContainerLowest,
                            labelStyle: AppTypography.bodySm.copyWith(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.onSurface,
                              fontWeight:
                                  isSelected ? FontWeight.w600 : FontWeight.w400,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: isSelected
                                    ? AppColors.primary
                                    : AppColors.subtleBorder,
                              ),
                            ),
                            showCheckmark: false,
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
                          hintText:
                              'Describe what changed. e.g. "We used to get 15 orders a day for ₹300 CPA, but since Monday costs doubled and messages stopped."',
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
                            return 'Please describe what happened with your ad';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 24),

                      // Optional Metrics Section
                      Text(
                        '4. Cost Per Acquisition / Message (Optional)',
                        style: AppTypography.headlineSm.copyWith(
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'If you know your CPA, enter it below to sharpen the AI diagnosis:',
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
                                Text(
                                  'Normal / Previous CPA',
                                  style: AppTypography.labelMd,
                                ),
                                const SizedBox(height: 6),
                                TextFormField(
                                  controller: _prevCpaController,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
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
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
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
                          onPressed: isLoading ? null : _submitDiagnosis,
                          icon: isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.auto_awesome, size: 20),
                          label: Text(
                            isLoading
                                ? 'Analyzing with AdLumen AI...'
                                : 'Analyze with AdLumen',
                            style: AppTypography.labelLg.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            disabledBackgroundColor:
                                AppColors.primary.withValues(alpha: 0.6),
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
        },
      ),
    );
  }
}
