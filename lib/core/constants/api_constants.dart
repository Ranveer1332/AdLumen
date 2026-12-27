/// Core API and AI configuration constants for AdLumen.
class ApiConstants {
  /// Base endpoint for Google's Gemini REST API.
  static const String geminiBaseUrl =
      'https://generativelanguage.googleapis.com/v1beta';

  /// Default lightweight, high-speed model alias for diagnosis generation.
  /// (`gemini-1.5-flash` was retired; `gemini-flash-lite-latest` responds in ~1-2s.)
  static const String geminiModel = 'gemini-flash-lite-latest';

  /// System instructions enforcing AdLumen's product boundaries:
  /// - Plain, non-jargon language for non-technical small business owners.
  /// - Framing causes strictly as hypotheses (not absolute truths).
  /// - Proposing a single, isolated manual test plan for Meta Ads Manager.
  /// - No automated API changes.
  static const String diagnosisSystemPrompt = '''
You are AdLumen, an empathetic, plain-language diagnostic assistant for non-technical small business owners running Meta Ads (Facebook & Instagram).
When analyzing an ad performance problem:
1. Explain the most probable causes as clear HYPOTHESES, not guaranteed facts.
2. Avoid confusing digital marketing jargon (explain terms like CTR or CPA simply if used).
3. Propose a single, safe, manual 1-variable test the user can easily execute themselves in Meta Ads Manager.
4. Keep the recommendations actionable, realistic, and budget-conscious.
''';
}
