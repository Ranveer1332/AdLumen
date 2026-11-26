import 'package:flutter/material.dart';

import '../models/ad_case.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'test_comparison_screen.dart';

/// Screen 4: Add Test Results Screen.
/// Allows business owners to record the spend and conversions resulting
/// from executing their manual test in Meta Ads Manager.
class AddTestResultsScreen extends StatefulWidget {
  final AdCase? adCase;

  const AddTestResultsScreen({
    super.key,
    this.adCase,
  });

  @override
  State<AddTestResultsScreen> createState() => _AddTestResultsScreenState();
}

class _AddTestResultsScreenState extends State<AddTestResultsScreen> {
  final _formKey = GlobalKey<FormState>();

  // Text Controllers
  late final TextEditingController _baselineSpendController;
  late final TextEditingController _baselineConversionsController;
  late final TextEditingController _testSpendController;
  late final TextEditingController _testConversionsController;
  late final TextEditingController _notesController;

  // Test Run Duration Pill
  String _selectedCompletion = 'Ran full 48-72 hours';

  final List<String> _completionOptions = const [
    'Ran full 48-72 hours',
    'Stopped early (high spend)',
    'Inconclusive delivery',
  ];

  @override
  void initState() {
    super.initState();
    // Pre-fill realistic baseline sample numbers for quick demoing
    _baselineSpendController = TextEditingController(text: '5000.00');
    _baselineConversionsController = TextEditingController(text: '10');
    _testSpendController = TextEditingController(text: '5000.00');
    _testConversionsController = TextEditingController(text: '18');
    _notesController = TextEditingController();
  }

  @override
  void dispose() {
    _baselineSpendController.dispose();
    _baselineConversionsController.dispose();
    _testSpendController.dispose();
    _testConversionsController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  double? _calculateCpa(String spendText, String convText) {
    final spend = double.tryParse(spendText.trim());
    final conv = double.tryParse(convText.trim());
    if (spend != null && conv != null && conv > 0) {
      return spend / conv;
    }
    return null;
  }

  void _submitTestResults() {
    if (_formKey.currentState?.validate() ?? false) {
      final baselineSpend =
          double.tryParse(_baselineSpendController.text.trim()) ?? 0;
      final baselineConv =
          int.tryParse(_baselineConversionsController.text.trim()) ?? 1;
      final testSpend =
          double.tryParse(_testSpendController.text.trim()) ?? 0;
      final testConv =
          int.tryParse(_testConversionsController.text.trim()) ?? 1;
      final notes = _notesController.text.trim();

      final caseTitle =
          widget.adCase?.title ?? 'Manual Placement & Budget Test';

      // Open Screen 5 (Comparison Screen) with deterministic math!
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TestComparisonScreen(
            caseTitle: caseTitle,
            baselineSpend: baselineSpend,
            baselineConversions: baselineConv,
            testSpend: testSpend,
            testConversions: testConv,
            completionStatus: _selectedCompletion,
            userNotes: notes.isEmpty ? null : notes,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final caseTitle =
        widget.adCase?.title ?? 'Manual Placement & Budget Test';
    final caseStep = widget.adCase?.stepDescription ??
        'Manual 72-hour test executed in Meta Ads Manager';

    final baselineCpa = _calculateCpa(
      _baselineSpendController.text,
      _baselineConversionsController.text,
    );
    final testCpa = _calculateCpa(
      _testSpendController.text,
      _testConversionsController.text,
    );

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
              'Record Test Outcome',
              style: AppTypography.headlineSm.copyWith(
                color: AppColors.onSurface,
              ),
            ),
            Text(
              'Closing the diagnostic loop',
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
                // Case Context Header
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.subtleBorder),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.slateBadgeBg,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'TEST COMPLETED',
                              style: AppTypography.labelSm.copyWith(
                                color: AppColors.slateBadgeText,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'Meta Ads Manager',
                            style: AppTypography.labelSm.copyWith(
                              color: AppColors.metadataText,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        caseTitle,
                        style: AppTypography.headlineSm.copyWith(
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        caseStep,
                        style: AppTypography.bodySm.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Question 1: Test Execution Status
                Text(
                  '1. Did the test run to completion?',
                  style: AppTypography.headlineSm.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _completionOptions.map((opt) {
                    final isSelected = _selectedCompletion == opt;
                    return FilterChip(
                      label: Text(opt),
                      selected: isSelected,
                      onSelected: (_) {
                        setState(() {
                          _selectedCompletion = opt;
                        });
                      },
                      selectedColor: AppColors.primary,
                      checkmarkColor: Colors.white,
                      labelStyle: AppTypography.labelMd.copyWith(
                        color: isSelected ? Colors.white : AppColors.onSurface,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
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
                const SizedBox(height: 28),

                // Section 2: Baseline (Before Test) Numbers
                Text(
                  '2. Baseline (Before Test) Performance',
                  style: AppTypography.headlineSm.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Enter the spend and results of the original ad before the test:',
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
                          Text('Original Spend', style: AppTypography.labelMd),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _baselineSpendController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            onChanged: (_) => setState(() {}),
                            style: AppTypography.bodyMd.copyWith(
                              color: AppColors.onSurface,
                            ),
                            decoration: InputDecoration(
                              prefixText: '₹ ',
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
                            validator: (v) =>
                                (v == null || v.trim().isEmpty) ? 'Required' : null,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Conversions / Leads', style: AppTypography.labelMd),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _baselineConversionsController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            style: AppTypography.bodyMd.copyWith(
                              color: AppColors.onSurface,
                            ),
                            decoration: InputDecoration(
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
                            validator: (v) =>
                                (v == null || v.trim().isEmpty) ? 'Required' : null,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (baselineCpa != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Original CPA: ₹${baselineCpa.toStringAsFixed(2)} per result',
                    style: AppTypography.labelSm.copyWith(
                      color: AppColors.metadataText,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 28),

                // Section 3: Test Ad (New Variable) Numbers
                Text(
                  '3. Test Ad (New Variable) Performance',
                  style: AppTypography.headlineSm.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Enter the spend and results recorded from your duplicate test ad:',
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
                          Text('Test Spend', style: AppTypography.labelMd),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _testSpendController,
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            onChanged: (_) => setState(() {}),
                            style: AppTypography.bodyMd.copyWith(
                              color: AppColors.onSurface,
                            ),
                            decoration: InputDecoration(
                              prefixText: '₹ ',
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
                            validator: (v) =>
                                (v == null || v.trim().isEmpty) ? 'Required' : null,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Test Conversions', style: AppTypography.labelMd),
                          const SizedBox(height: 6),
                          TextFormField(
                            controller: _testConversionsController,
                            keyboardType: TextInputType.number,
                            onChanged: (_) => setState(() {}),
                            style: AppTypography.bodyMd.copyWith(
                              color: AppColors.onSurface,
                            ),
                            decoration: InputDecoration(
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
                            validator: (v) =>
                                (v == null || v.trim().isEmpty) ? 'Required' : null,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (testCpa != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Test CPA: ₹${testCpa.toStringAsFixed(2)} per result',
                    style: AppTypography.labelSm.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
                const SizedBox(height: 28),

                // Section 4: Qualitative Observations
                Text(
                  '4. What did you notice? (Optional)',
                  style: AppTypography.headlineSm.copyWith(
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _notesController,
                  maxLines: 3,
                  style: AppTypography.bodyMd.copyWith(color: AppColors.onSurface),
                  decoration: InputDecoration(
                    hintText:
                        'e.g. Reels placement drove almost all conversions while Feed was quiet, proving the placement hypothesis.',
                    hintStyle: AppTypography.bodyMd.copyWith(
                      color: AppColors.metadataText,
                    ),
                    filled: true,
                    fillColor: AppColors.surfaceContainerLowest,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.subtleBorder),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: AppColors.subtleBorder),
                    ),
                    contentPadding: const EdgeInsets.all(14),
                  ),
                ),
                const SizedBox(height: 32),

                // Compare Outcomes Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: _submitTestResults,
                    icon: const Icon(Icons.calculate_outlined, size: 20),
                    label: Text(
                      'Compare Outcomes & View Report',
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
