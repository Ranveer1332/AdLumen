# AdLumen

> **AI-assisted Meta Ads diagnostic app for non-technical small business owners.**  
> Built with Flutter, Dart, Clean Architecture, BLoC (`flutter_bloc`), and the Google Gemini REST API.

---

## Problem

Small business owners running Facebook and Instagram ads often struggle when Cost Per Acquisition (CPA) spikes or leads drop:

- Meta Ads Manager is filled with jargon (`CPM`, `CTR`, `Frequency`, `Learning Phase`).
- Panic edits (changing budget, creative, and audience simultaneously) reset delivery stability and waste spend.

## Solution

**AdLumen** provides a calm, plain-language diagnostic workflow without making any automated changes to live ad accounts:

1. **Guided Symptom Intake:** Users describe what happened in everyday English with quick-select symptom chips and multi-placement filters (`Instagram Reels`, `Stories`, `Feed`, `Facebook`).
2. **AI Root-Cause Hypotheses:** Google Gemini analyzes the symptoms and returns structured, jargon-free hypotheses, observations, a single 1-variable manual test plan, duration, and daily budget in Indian Rupees (`₹`).
3. **Deterministic Outcome Math:** After running the test, users record spend and conversions. Before-vs-after CPA and percentage deltas are computed in **pure Dart** (never delegated to an LLM).
4. **Fail-Safe Reliability:** If no API key is configured, the device is offline, or the API times out/errors, `DiagnosisRepositoryImpl` automatically falls back to deterministic local diagnostic rules so the app never crashes.

---

## Architecture

AdLumen follows **Clean Architecture** (`domain`, `data`, `presentation`) with unidirectional **BLoC** state management:

```mermaid
flowchart TD
    subgraph Presentation["Presentation Layer (UI & BLoC)"]
        UI["Flutter Screens & Widgets\n(Home, Questionnaire, Test Plan, Results, Comparison, History)"]
        DiagBloc["DiagnosisBloc\n(Initial, Loading, Success, Failure)"]
        HistBloc["HistoryBloc\n(Initial, Loading, Loaded, Error)"]
        UI <-->|"Events / States"| DiagBloc
        UI <-->|"Events / States"| HistBloc
    end

    subgraph Domain["Domain Layer (Pure Dart)"]
        Entity["DiagnosisHypothesis"]
        DiagRepo["IDiagnosisRepository"]
        HistRepo["ICaseHistoryRepository"]
    end

    subgraph Data["Data Layer (API, Models & Storage)"]
        Model["DiagnosisHypothesisModel\n(fromJson / toJson)"]
        Gemini["GeminiDiagnosisDataSource\n(HTTP POST + x-goog-api-key)"]
        DiagImpl["DiagnosisRepositoryImpl\n(Gemini + Offline Fallback)"]
        HistImpl["CaseHistoryRepositoryImpl\n(In-Memory Offline-First)"]
    end

    DiagBloc --> DiagRepo
    HistBloc --> HistRepo
    DiagImpl -.->|"implements"| DiagRepo
    HistImpl -.->|"implements"| HistRepo
    DiagImpl --> Gemini
    DiagImpl --> Entity
    Gemini --> Model
```

### Key Project Structure

```text
assets/
├── icon/app_icon.png                     # Master app launcher icon
└── images/                               # Branded emblem & logo for splash/header
lib/
├── core/
│   ├── constants/api_constants.dart      # Gemini base URL, model alias & system prompt
│   └── errors/failures.dart              # Domain Failure hierarchy
├── features/
│   ├── diagnosis/
│   │   ├── domain/                       # Entity & IDiagnosisRepository contract
│   │   ├── data/                         # JSON model, Gemini REST data source & repo impl
│   │   └── presentation/bloc/            # DiagnosisEvent, DiagnosisState, DiagnosisBloc
│   └── history/
│       ├── domain/                       # ICaseHistoryRepository contract
│       ├── data/                         # CaseHistoryRepositoryImpl (in-memory)
│       └── presentation/bloc/            # HistoryEvent, HistoryState, HistoryBloc
├── models/ad_case.dart                   # AdCase model, status/action enums & sample data
├── screens/                              # 6 app screens + MainNavigationScreen shell
├── theme/                                # AppColors & AppTypography tokens
├── widgets/                              # 7 modular Home & navigation widgets
└── main.dart                             # App entry point & root HistoryBloc provider
```

---

## App Screens

| Screen | File | Purpose |
| :--- | :--- | :--- |
| **Splash** | `lib/screens/splash_screen.dart` | Branded fade/scale launch screen transitioning to `MainNavigationScreen` |
| **Root Shell** | `lib/screens/main_navigation_screen.dart` | `IndexedStack` bottom-nav shell (Home & History) and action routing |
| **1. Home** | `lib/screens/home_screen.dart` | Trust banner, hero diagnosis CTA, reactive top 3 recent cases (`HistoryBloc`) |
| **2. Questionnaire** | `lib/screens/diagnosis_question_screen.dart` | `Form` validation, multi-select `FilterChip`s, `₹` CPA inputs, `BlocConsumer<DiagnosisBloc>` |
| **3. Test Plan** | `lib/screens/diagnosis_result_screen.dart` | Hypothesis card, 4-step manual Ads Manager checklist, save to `HistoryBloc` |
| **4. Add Test Results** | `lib/screens/add_test_results_screen.dart` | Spend/conversion entry with lifecycle-managed controllers and live CPA preview |
| **5. Outcome Comparison** | `lib/screens/test_comparison_screen.dart` | Pure Dart before/after CPA comparison, emerald/amber verdict, save outcome |
| **6. Case History** | `lib/screens/history_screen.dart` | Full archive of saved investigations and count via `BlocBuilder<HistoryBloc>` |

---

## Tech Stack

- **Framework & Language:** Flutter (Material 3), Dart (`sdk: ^3.13.7`)
- **State Management:** `flutter_bloc` (`^9.1.2`) + `setState` for local ephemeral UI state (chips, tabs, live form math)
- **Networking & JSON:** `http` (`^1.2.2`), `dart:convert` (`jsonEncode` / `jsonDecode`)
- **AI Engine:** Google Gemini REST API (`v1beta/models/gemini-flash-lite-latest:generateContent`)
- **Testing & Linting:** `flutter_test`, `http/testing.dart` (`MockClient`), `flutter_lints` (`^6.0.0`)

---

## Getting Started

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run in Offline / Fallback Mode (No API Key Needed)
```bash
flutter run
```
Without a key, AdLumen automatically uses its deterministic local diagnostic engine so every screen works offline.

### 3. Run with Live Gemini AI
1. Create a Gemini API key in [Google AI Studio](https://aistudio.google.com/apikey).
2. Create `env.json` in the project root (already ignored by `.gitignore`):
   ```json
   {
     "GEMINI_API_KEY": "YOUR_GEMINI_API_KEY"
   }
   ```
3. Run the app:
   ```bash
   flutter run --dart-define-from-file=env.json
   ```

> **Security Note:** The key is sent via the `x-goog-api-key` HTTP header and read via `String.fromEnvironment('GEMINI_API_KEY')` so no secrets are ever committed to Git. For a public production release, route API calls through a backend server/proxy so the key is not embedded inside the client binary.

---

## Verification & Tests

```bash
flutter analyze
flutter test
```

Latest verification results on `my-build`:
- **`flutter analyze`:** `No issues found!`
- **`flutter test`:** **`22 / 22` tests passing**
  - `test/splash_screen_test.dart` — branded splash screen render and transition to `MainNavigationScreen`
  - `test/diagnosis_bloc_test.dart` — initial, loading, success, failure, reset, missing-key & `SocketException` offline fallback
  - `test/diagnosis_json_test.dart` — `fromJson`/`toJson` round-trip, missing/`null` & numeric field parsing, mocked `POST` header/UTF-8 fenced-JSON parsing, non-200 & malformed JSON `ServerFailure`
  - `test/history_bloc_test.dart` — load, prepend/update without duplicates, delete
  - `test/cpa_comparison_test.dart` — winning, losing, and zero-conversion math safety
  - `test/diagnosis_flow_test.dart` — end-to-end Screen 2 → `DiagnosisBloc` → Screen 3 → Save → `HistoryScreen`
  - `test/widget_test.dart` — Home UI elements and multi-screen navigation

---

## Planned Next Improvements

- Swap `CaseHistoryRepositoryImpl` from in-memory storage to **Firebase Cloud Firestore** (or local persistence) behind `ICaseHistoryRepository`.
- Move Gemini API requests behind a backend proxy for production key protection.
