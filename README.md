# AdLumen 💡
> **AI-Assisted Ad Diagnostics for Small Business Owners (Meta Ads)**  
> *Built with Flutter, BLoC, Clean Architecture, and Google Gemini 1.5 Flash.*

---

## 🌟 The Problem
Non-technical small business owners waste thousands of dollars on digital advertising (primarily Meta: Instagram and Facebook). When cost-per-acquisition (CPA) spikes or customer inquiries drop:
1. They face intimidating digital marketing dashboards filled with jargon (CTR, Frequency, CPM, ROAS, Delivery learning phase).
2. They panic and make random changes (changing the budget, swapping images, changing audiences simultaneously).
3. They trigger delivery shock, reset Meta's learning phase, and waste even more money.

## 🎯 The Solution: AdLumen
**AdLumen** is an empathetic, plain-language diagnostic and testing assistant:
* **Guided Investigation:** Users describe symptoms in their own everyday language—no ad jargon required.
* **Plain-Language Hypotheses:** AI analyzes performance changes and frames root causes strictly as *hypotheses* rather than guaranteed facts.
* **1-Variable Manual Test Plan:** Formulates a safe, isolated step-by-step test plan for Meta Ads Manager with recommended test duration and rupee (`₹`) daily budgets.
* **Zero Math Hallucination:** Computes before-and-after outcome comparisons in **100% deterministic Dart math**, never delegating arithmetic to an LLM.
* **Fail-Safe Offline Safety:** Integrated local diagnostic rulebook guarantees the app **never crashes** during live demos or spotty internet connectivity.

---

## 🏛️ Clean Architecture & BLoC Pattern

AdLumen follows strict enterprise **Clean Architecture** with unidirectional data flow:

```mermaid
flowchart TD
    subgraph PresentationLayer["1. Presentation Layer (UI & State)"]
        UI["Flutter Screens & Widgets\n(Home, Questionnaire, Test Plan, Outcome Report)"]
        DiagnosisBloc["DiagnosisBloc\n(Events & States)"]
        HistoryBloc["HistoryBloc\n(Cases & Persistence)"]
        UI <-->|Events / States| DiagnosisBloc
        UI <-->|Events / States| HistoryBloc
    end

    subgraph DomainLayer["2. Domain Layer (Pure Business Logic)"]
        HypothesisEntity["DiagnosisHypothesis Entity"]
        RepoContracts["IDiagnosisRepository\nICaseHistoryRepository"]
    end

    subgraph DataLayer["3. Data Layer (APIs & Persistence)"]
        GeminiSource["GeminiDiagnosisDataSource\n(Google Gemini 1.5 Flash REST)"]
        LocalMock["Deterministic Fallback Engine\n(Zero-Failure Offline Safety)"]
        CaseRepoImpl["CaseHistoryRepositoryImpl\n(Offline-first Persistence)"]
        DiagRepoImpl["DiagnosisRepositoryImpl"]
    end

    DiagnosisBloc --> RepoContracts
    HistoryBloc --> RepoContracts
    RepoContracts <|.. DiagRepoImpl
    RepoContracts <|.. CaseRepoImpl
    DiagRepoImpl --> GeminiSource
    DiagRepoImpl --> LocalMock
```

---

## 📱 App Walkthrough (The 6 Screens)

| Screen | Purpose | Key Concept / Widget |
| :--- | :--- | :--- |
| **1. Home Screen** | Dashboard with trust badge, hero action card, and reactive recent cases. | `IndexedStack`, `RecentCaseCard`, `BlocBuilder<HistoryBloc, HistoryState>` |
| **2. Questionnaire** | Plain-language symptom collection & multi-placement selection. | `FormState`, `FilterChip`, `BlocConsumer<DiagnosisBloc, DiagnosisState>` |
| **3. Test Plan** | Structured diagnosis card, 4-step checklist, and rupee test budget. | `DiagnosisHypothesis`, circular numbered steps, `SaveCaseEvent` |
| **4. Add Test Results** | Live CPA calculation as user inputs test spend and conversions. | `TextEditingController`, live `setState()`, currency prefix |
| **5. Outcome Comparison** | Deterministic before-vs-after math and Ads Manager decision banner. | Pure Dart arithmetic (`pctImprovement`), zero LLM math hallucination |
| **6. Case History** | Complete archive of past investigations and active test plans. | `HistoryBloc`, reactive state updates, filter pill badges |

---

## 🧪 Verification & Quality Assurance

AdLumen maintains strict test coverage and zero code smells:
* **`flutter analyze`:** `No issues found! (0 warnings, 0 errors)`
* **`flutter test`:** **10/10 tests passing**
  * `test/diagnosis_bloc_test.dart`: Unit tests for initial state, loading state, success state, and fail-safe fallback.
  * `test/history_bloc_test.dart`: Unit tests for loading, prepending new cases, and deleting cases.
  * `test/diagnosis_flow_test.dart`: End-to-end integration test from symptom input $\rightarrow$ AI BLoC $\rightarrow$ Test Plan screen $\rightarrow$ Save to History.
  * `test/widget_test.dart`: Complete 7-element Home UI and full app navigation stack test.

---

## 🚀 How to Run AdLumen

### 1. Fetch Dependencies
```bash
flutter pub get
```

### 2. Run with Gemini AI API (Optional)
AdLumen supports passing your Gemini API key securely at compile-time:
```bash
flutter run --dart-define=GEMINI_API_KEY=your_gemini_api_key_here
```
*(Note: If no API key is passed, AdLumen's built-in fail-safe engine automatically handles diagnoses locally so the app runs smoothly offline!)*

### 3. Run on Target Platform
```bash
# macOS Desktop
flutter run -d macos

# Chrome Web
flutter run -d chrome

# Connected Android/iOS Device
flutter run
```

### 4. Run Test Suite
```bash
flutter test
```

---

## 🎓 For Learning: Returning to the Beginner Checkpoint

If you want to step through building AdLumen again from scratch after exams:
```bash
# Switch to the frozen beginner checkpoint
git checkout learning-checkpoint

# Or create your own branch from it
git checkout -b my-learning-journey learning-checkpoint
```
Every concept is thoroughly explained line-by-line in **[EXPLAINED_CONCEPTS.md](file:///Users/bro_1332/Documents/AdLumen/EXPLAINED_CONCEPTS.md)**.
For the complete 4-day roadmap and judge defense answers, see **[ROADMAP.md](file:///Users/bro_1332/Documents/AdLumen/ROADMAP.md)**.
