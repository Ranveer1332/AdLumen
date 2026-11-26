/// Represents the progress state of an advertising diagnostic case.
enum CaseStatusType { inProgress, readyToRun, testRunning, resultsSubmitted }

/// The specific user action recommended for this case.
enum CaseActionType {
  continueDiagnosis,
  viewTestPlan,
  addTestResults,
  viewTestResults,
}

/// Element 5 Data Model: Represents an advertising diagnostic case in AdLumen.
/// Cleanly models real-world small business ad issues (e.g. drop in messages or placement test).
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

  /// Sample cases tailored to AdLumen's product purpose (no fabricated metrics)
  static List<AdCase> get sampleCases => const [
    AdCase(
      id: 'case-messages-drop',
      title: 'Messages dropped suddenly',
      platform: 'Meta Ads',
      lastUpdatedText: 'Updated 2 hours ago',
      statusText: 'Diagnosis in progress',
      statusType: CaseStatusType.inProgress,
      stepDescription:
          'Step 2 of 4: Evaluating audience fatigue & creative frequency',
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
      stepDescription:
          'Test plan saved • Manual Feed vs. Reels placement split',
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
    AdCase(
      id: 'case-workshop-roas',
      title: 'B2B Workshop Signups – Broad vs Lookalike',
      platform: 'Meta Ads',
      lastUpdatedText: 'Updated Oct 14',
      statusText: 'Results submitted',
      statusType: CaseStatusType.resultsSubmitted,
      stepDescription: 'Outcome recorded: Broad audience ROAS +18%',
      actionLabel: 'View test results',
      actionType: CaseActionType.viewTestResults,
      isSamplePreview: true,
    ),
  ];
}
