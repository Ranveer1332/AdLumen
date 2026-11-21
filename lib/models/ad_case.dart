enum CaseStatusType {
  inProgress,
  readyToRun,
  testRunning,
  resultsSubmitted,
}

enum CaseActionType {
  continueDiagnosis,
  viewTestPlan,
  addTestResults,
  viewTestResults,
}

/// Represents an advertising diagnostic case in AdLumen.
/// For the MVP preview, sample cases illustrate real small-business ad scenarios
/// (e.g. sudden drop in messages or placement test) without fabricated metrics.
class AdCase {
  final String id;
  final String title;
  final String platform;
  final String lastUpdatedText;
  final String statusText;
  final CaseStatusType statusType;
  final String stepDescription;
  final String actionLabel;
  final CaseActionType actionType;
  final bool isSamplePreview;

  const AdCase({
    required this.id,
    required this.title,
    required this.platform,
    required this.lastUpdatedText,
    required this.statusText,
    required this.statusType,
    required this.stepDescription,
    required this.actionLabel,
    required this.actionType,
    this.isSamplePreview = true,
  });

  /// Sample preview cases tailored to AdLumen's product purpose
  static List<AdCase> get sampleCases => const [
        AdCase(
          id: 'case-messages-drop',
          title: 'Messages dropped suddenly',
          platform: 'Meta Ads',
          lastUpdatedText: 'Updated 2 hours ago',
          statusText: 'Diagnosis in progress',
          statusType: CaseStatusType.inProgress,
          stepDescription: 'Step 2 of 4: Evaluating audience fatigue & creative frequency',
          actionLabel: 'Continue diagnosis',
          actionType: CaseActionType.continueDiagnosis,
          isSamplePreview: true,
        ),
        AdCase(
          id: 'case-placement-test',
          title: 'Placement test',
          platform: 'Meta Ads',
          lastUpdatedText: 'Updated yesterday',
          statusText: 'Ready to run',
          statusType: CaseStatusType.readyToRun,
          stepDescription: 'Test plan saved • Manual Feed vs. Reels placement split',
          actionLabel: 'View test plan',
          actionType: CaseActionType.viewTestPlan,
          isSamplePreview: true,
        ),
        AdCase(
          id: 'case-cpa-spike',
          title: 'Sudden CPA spike after budget increase',
          platform: 'Meta Ads',
          lastUpdatedText: 'Updated 3 days ago',
          statusText: 'Test running',
          statusType: CaseStatusType.testRunning,
          stepDescription: 'Manual 72-hour budget stabilization test in Meta',
          actionLabel: 'Add test results',
          actionType: CaseActionType.addTestResults,
          isSamplePreview: true,
        ),
      ];
}
