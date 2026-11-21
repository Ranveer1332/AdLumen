# AdLumen

AdLumen is an AI-assisted diagnostic and testing mobile application built with Flutter & Dart for non-technical small business owners running digital ads (primarily on Meta: Facebook and Instagram).

---

## 1. Current Project Status: Home Screen UI

Only the **Home screen UI** is currently implemented:
* The screen is fully scrollable and responsive.
* All buttons are interactive and clickable, but **do not navigate** to other screens yet.
* All visual tokens follow the `DESIGN.md` specification and the provided design references.

---

## 2. Product Purpose & Workflow

When ad performance drops or costs surge (e.g. CPA spikes or message inquiries drop), small business owners often experience confusion and anxiety. AdLumen acts as a calm, transparent marketing and diagnostic partner:

1. **Problem Description:** The user describes their advertising issue in plain language.
2. **Context Gathering:** AdLumen asks clarifying questions to pinpoint campaign changes.
3. **Hypothesis Generation:** Explanations are framed strictly as **hypotheses** (possibilities to test), never as absolute facts.
4. **Suggested Test:** Proposes a single, low-risk, controlled manual test plan.
5. **Manual Execution:** The business owner makes ad changes manually inside Meta Ads Manager. AdLumen never connects to Meta APIs or automates changes.
6. **Results & Interpretation:** The user inputs test numbers, and AdLumen deterministically calculates before/after percentage deltas directly in Dart code and offers a cautious interpretation.

---

## 3. Non-Negotiable Product Rules

* **Zero Meta Automation:** AdLumen never launches, modifies, or accesses ad accounts.
* **No Invented Metrics:** Sample preview data is explicitly labeled as `(Sample cases shown for preview)`.
* **Causes are Hypotheses:** Explanations are possibilities to test, not definitive facts.
* **Deterministic Arithmetic:** Numerical calculations are computed in application Dart code, never delegated to generative AI arithmetic.
* **No Insights Tab in MVP:** Strictly focused on Home, Diagnosis, Test Plan, Test Results, and History.

---

## 4. Home Screen Widget Architecture

The Home screen UI is cleanly divided into modular, reusable components:

* **[lib/screens/home_screen.dart](file:///Users/bro_1332/Documents/AdLumen/lib/screens/home_screen.dart):** The main scrollable screen containing the scaffold and bottom bar.
* **[lib/widgets/home_header.dart](file:///Users/bro_1332/Documents/AdLumen/lib/widgets/home_header.dart):** Brand mark, "AdLumen" wordmark, uppercase "HOME" label, and profile avatar button.
* **[lib/widgets/greeting_section.dart](file:///Users/bro_1332/Documents/AdLumen/lib/widgets/greeting_section.dart):** Personalized greeting with safe fallback, verified badge, subtitle (*"Understand what changed in your ads."*), and trust banner (*"Self-guided diagnostics • No automated ad changes"*).
* **[lib/widgets/guided_investigation_card.dart](file:///Users/bro_1332/Documents/AdLumen/lib/widgets/guided_investigation_card.dart):** Pine teal gradient card with a `"GUIDED INVESTIGATION"` badge and prominent `"Start a Diagnosis"` button.
* **[lib/widgets/recent_case_card.dart](file:///Users/bro_1332/Documents/AdLumen/lib/widgets/recent_case_card.dart):** Cards showing platform, timestamp, semantic status badges (amber in-progress, emerald ready-to-run, slate test-running), and action wells.
* **[lib/widgets/new_user_help_card.dart](file:///Users/bro_1332/Documents/AdLumen/lib/widgets/new_user_help_card.dart):** Reassurance card explaining plain-language diagnostics and manual testing safety.
* **[lib/widgets/ad_lumen_bottom_nav.dart](file:///Users/bro_1332/Documents/AdLumen/lib/widgets/ad_lumen_bottom_nav.dart):** Two-tab navigation bar (**Home** and **History**).

For a complete breakdown of every Flutter concept used, alternative options, and why each architectural decision was made, read **[EXPLAINED_CONCEPTS.md](file:///Users/bro_1332/Documents/AdLumen/EXPLAINED_CONCEPTS.md)**.

---

## 5. How to Run the App

```bash
# Fetch dependencies
flutter pub get

# Run on connected device, simulator, or desktop
flutter run

# Run on specific target
flutter run -d macos
flutter run -d chrome

# Run tests
flutter test
```
