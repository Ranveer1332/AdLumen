# AdLumen Hackathon Roadmap & Flutter Mastery Guide
**Timeline:** November 25 – November 28, 2026  
**Target:** Hackathon Submission + Complete Conceptual Understanding (No "Vibe Coding")

---

## 1. Executive Summary & Honest Reality Check

Building a full-stack Flutter app with AI and Cloud backend while learning advanced concepts from scratch in **3 days** sounds intimidating, but it is **100% achievable** under one condition:

> **We do not learn theory in the abstract.**  
> Every single concept—Clean Architecture, BLoC, Repository Pattern, REST/Gemini API, and Firebase—is learned by building a concrete, working part of AdLumen.

### Why This Is Achievable
1. **The Foundation is Done:** Typography cascade, design tokens (`AppColors`), layout constraints, and core UI widgets (`Row`, `Column`, `Stack`, `Positioned`, `ClipRRect`, `Wrap`, `BoxDecoration`) are already built and verified.
2. **Flutter is Modular (LEGO System):** Subsequent screens do not introduce 50 new UI widgets; they reuse these exact same layout patterns with different data models.
3. **Disciplined MVP Scope:** AdLumen focuses strictly on diagnosing ad performance changes, generating actionable hypotheses via Gemini API, and planning a single manual test for Meta Ads Manager. No bloated, unnecessary features.
4. **Secret Weapon ([EXPLAINED_CONCEPTS.md](file:///Users/bro_1332/Documents/AdLumen/EXPLAINED_CONCEPTS.md)):** Every widget decision, alternative option, and architectural choice is documented line-by-line so you can defend your project in front of hackathon judges.

---

## 2. Architecture: Clean Architecture + BLoC + Repository Pattern

To make the codebase professional, maintainable, and easy to explain to judges, AdLumen follows **Clean Architecture**:

```mermaid
flowchart TD
    subgraph PresentationLayer["Presentation Layer (UI & State)"]
        UI["Widgets & Screens\n(Home, Diagnosis, Results, History)"]
        BLoC["BLoC / Cubit\n(DiagnosisBloc, HistoryBloc)"]
        UI <-->|Events & States| BLoC
    end

    subgraph DomainLayer["Domain Layer (Business Logic & Contracts)"]
        Entities["Core Models & Entities\n(AdCase, DiagnosisResult, TestPlan)"]
        RepoInterfaces["Repository Interfaces (Contracts)\n(IDiagnosisRepository, ICaseHistoryRepository)"]
    end

    subgraph DataLayer["Data Layer (Data Sources & APIs)"]
        RepoImpl["Repository Implementations\n(DiagnosisRepositoryImpl, CaseHistoryRepositoryImpl)"]
        GeminiAPI["Gemini AI Remote Data Source\n(REST / google_generative_ai)"]
        FirestoreDB["Cloud Firestore Data Source\n(Firebase Persistence)"]
        MockDB["Local Fallback Data Source\n(Zero-Failure Offline Safety)"]
    end

    BLoC --> RepoInterfaces
    RepoInterfaces <|.. RepoImpl
    RepoImpl --> GeminiAPI
    RepoImpl --> FirestoreDB
    RepoImpl --> MockDB
```

---

## 3. Curriculum Mapping: 8 Core Flutter Concepts in AdLumen

| # | Concept on Your List | How AdLumen Implements It | What You Learn & Defend |
|---|----------------------|---------------------------|-------------------------|
| **1** | **Dart & OOP Fundamentals** | Data models (`AdCase`, `DiagnosisResult`), `enums` (`CaseStatusType`, `CaseActionType`), `abstract class` for repositories, immutable constructors (`const`), and `copyWith`. | Object-oriented modeling, encapsulation, immutability, and polymorphism in Dart. |
| **2** | **Widget Lifecycle** | Knowing when `StatelessWidget` renders vs. when `StatefulWidget` mounts, calls `initState()`, updates, and cleans up resources in `dispose()`. | Resource management, avoiding memory leaks with `TextEditingController` and `FocusNode`. |
| **3** | **State Management (BLoC)** | Creating `DiagnosisBloc`: <br>• **Events:** `StartDiagnosis`, `SubmitAdMetrics`<br>• **States:** `DiagnosisInitial`, `DiagnosisLoading`, `DiagnosisLoaded`, `DiagnosisError`. | Predictable, unidirectional data flow. Widgets only render states and emit events; business logic never pollutes UI. |
| **4** | **Clean Architecture** | Structuring the project into distinct layers: `presentation/`, `domain/`, and `data/`. | Separation of concerns: why enterprise teams structure Flutter apps this way to prevent spaghetti code. |
| **5** | **Repository Pattern & DI** | Creating abstract contracts (`IDiagnosisRepository`), implemented by concrete classes (`DiagnosisRepositoryImpl`). Injected via `RepositoryProvider`. | Decoupling: The UI does not know or care whether data comes from Gemini, Firestore, or local memory. |
| **6** | **REST APIs & Async Programming** | Making asynchronous calls (`Future<T>`, `async`/`await`, `try/catch`) to the **Gemini API** (`generativelanguage.googleapis.com` or SDK) with prompt engineering to return structured JSON hypotheses. | Asynchronous concurrency, handling timeouts, network latency, and JSON serialization. |
| **7** | **Firebase & Firestore** | Persisting diagnosis cases and their before/after test plans in Cloud Firestore collections for the History tab. | Cloud NoSQL persistence, document schemas, and real-time streaming data. |
| **8** | **Debugging & Testing Basics** | Running `flutter analyze`, unit tests for BLoCs/Repositories, and widget tests (`test/widget_test.dart`). | Verifiable quality assurance; proving your app works before touching it in front of judges. |

---

## 4. The Danger Zone & Defensive Strategy: "The Firebase Trap"

In hackathons, the most common pitfall for Flutter developers is **native configuration paralysis**:
- Spending 5–8 hours debugging CocoaPods, Xcode signing identities, Android `build.gradle` namespace issues, or Google Cloud SHA-1 fingerprint mismatches.

### Our Strategy: The Repository Pattern Safety Net
Because we enforce the **Repository Pattern**:
1. We write `abstract class ICaseHistoryRepository`.
2. We create two implementations:
   - `FirestoreCaseHistoryRepository` (Connects to live Firebase Firestore).
   - `LocalMemoryCaseHistoryRepository` (Safe, zero-config local persistence).
3. If Firebase configuration on your local machine is quick and smooth, we use Firestore.
4. If native build issues arise, we switch the injection to the Local/Mock repository with **one single line of code**.
5. **Outcome:** Your app will **never break or fail to build** on submission day.

---

## 5. Day-by-Day Master Schedule (Nov 25 – Nov 28)

### **Day 1: November 25 (Today) — Complete Presentation Foundation**
- [x] Design tokens & typography cascade (`AppColors`, `AppTypography`).
- [x] Home Header, Greeting Section, Hero Guided Card, Recent Cases Header, Recent Case Cards.
- [x] **Element 6:** "New to AdLumen?" Reassurance & Safety Card.
- [x] **Element 7:** Bottom Navigation Bar (`Home` & `History` tabs).
- [x] Set up Clean Architecture directory tree (`core/`, `features/diagnosis/`, `features/history/`).

### **Day 2: November 26 — BLoC, Gemini API & Async Programming**
- [x] Add dependencies: `flutter_bloc` and `http`.
- [x] **Domain Layer:** Define `DiagnosisHypothesis` entity and `IDiagnosisRepository` contract.
- [x] **Data Layer (Gemini):** Implement `GeminiDiagnosisDataSource` to send structured ad prompt (metric changes, audience, budget) and parse returned hypotheses.
- [x] **Presentation Layer (BLoC):** Build `DiagnosisBloc` (Events $\rightarrow$ State transitions: `Loading` spinner $\rightarrow$ `Loaded` hypothesis card).
- [x] **Diagnosis UI:** Build Screen 2 (Question input flow) & Screen 3 (Hypothesis & Test Plan display) and wire directly into `DiagnosisBloc`.
- [x] **Fail-Safe Offline Safety:** Built deterministic local diagnosis fallback engine in `DiagnosisRepositoryImpl` for 100% demo uptime.

### **Day 3: November 27 — Persistence, Lifecycle & Test Results Comparison**
- [x] **Widget Lifecycle:** Build Screen 4 ("Add Test Results" Form) using `StatefulWidget` (`TextEditingController`, form validation, `dispose`).
- [x] **Deterministic Math:** Build Screen 5 (Before vs. After Test Comparison with Dart calculations: CPA $\Delta$, Conversion rate $\Delta$).
- [x] **History Screen:** Build Screen 6 (Reusing `RecentCaseCard` with tab routing).
- [x] **Data Layer (Persistence):** Local case history persistence with `CaseHistoryRepositoryImpl` and `HistoryBloc` (`LoadHistoryEvent`, `SaveCaseEvent`, `DeleteCaseEvent`).
- [x] **Reactive State Flow:** Saving test plans on Screen 3 automatically prepends cases to Home and History screens.

### **Day 4: November 28 — Polish, Rehearsal & Submission Day**
- [x] Run `flutter analyze` (0 warnings, 0 errors).
- [x] Run full test suite (`flutter test`) — 10/10 passing tests across BLoCs, repositories, and widget flows.
- [x] Review [EXPLAINED_CONCEPTS.md](file:///Users/bro_1332/Documents/AdLumen/EXPLAINED_CONCEPTS.md) for judge defense questions.
- [x] Preserved frozen `learning-checkpoint` branch in Git for personal post-exam step-by-step rebuild.
- [x] Complete hackathon submission writeup and demo documentation in [README.md](file:///Users/bro_1332/Documents/AdLumen/README.md).

---

## 6. Hackathon Defense Cheat Sheet: Questions Judges Will Ask

1. **"Why did you use Clean Architecture for a hackathon project?"**
   - *Answer:* "To decouple our business logic from external services. Because of the Repository Pattern, we can swap between Gemini AI, Firestore, or offline storage without touching a single UI widget."
2. **"Why BLoC instead of setState or Provider?"**
   - *Answer:* "BLoC enforces predictable, unidirectional data flow through explicit Events and States. It makes asynchronous AI operations (like waiting for Gemini's diagnosis) cleanly testable and separates UI from business logic."
3. **"Why not automate changes directly in Meta Ads Manager via API?"**
   - *Answer:* "Business safety. Small business owners don't trust an automated bot to make unverified budget and creative changes to their live ad spend. AdLumen diagnoses the issue, formulates a hypothesis, and gives them a clear, manual 1-variable test plan they control."
