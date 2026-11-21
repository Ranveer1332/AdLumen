# AdLumen: Home Screen Concepts & Architectural Decisions

This document explains the core Flutter and Dart concepts used to build the **AdLumen Home screen UI**. It is designed as an educational, step-by-step guide for understanding **what** was built, **what alternative options exist in Flutter**, and **why** each specific approach was chosen.

---

## 1. Project Folder Structure

### What We Used
```
lib/
├── main.dart                       # App entry point & global MaterialApp theme
├── theme/
│   ├── app_colors.dart             # Centralized design tokens for colors
│   └── app_typography.dart         # Typographic scale & font-family fallbacks
├── models/
│   └── ad_case.dart                # Diagnostic case data model & sample preview data
├── widgets/
│   ├── home_header.dart            # Top bar (Logo, AdLumen, HOME, Profile avatar)
│   ├── greeting_section.dart       # Greeting, verified badge, subtitle, trust pill
│   ├── guided_investigation_card.dart # Large teal gradient action card
│   ├── recent_case_card.dart       # Individual diagnostic case card with status badges
│   ├── new_user_help_card.dart     # Educational reassurance card for small business owners
│   └── ad_lumen_bottom_nav.dart    # 2-tab bottom navigation bar
└── screens/
    └── home_screen.dart            # Self-contained Home screen UI
```

### Alternate Options
* **Monolithic single file:** Putting all 500+ lines of UI directly into `main.dart` or a single `home_screen.dart`.
* **Feature-first modularization:** Creating dozens of nested directories like `features/home/presentation/widgets/`.

### Why We Chose This
* **Bite-sized, readable files:** Each file has a single responsibility and is under 150 lines. As a beginner, you can open any widget and immediately understand everything it does without scrolling through unrelated code.
* **No over-engineering:** We avoided enterprise multi-package architecture while still keeping the code clean, modular, and easy to inspect.

---

## 2. Design Tokens & Centralized Theming

### What We Used
* [app_colors.dart](file:///Users/bro_1332/Documents/AdLumen/lib/theme/app_colors.dart) and [app_typography.dart](file:///Users/bro_1332/Documents/AdLumen/lib/theme/app_typography.dart) contain static constant definitions matching the **Luminous Clarity** design tokens from `DESIGN.md`.
* Widgets reference `AppColors.primary`, `AppColors.surface`, `AppTypography.headlineSm`, etc.

### Alternate Options
* **Hardcoded Values:** Writing `Color(0xFF005C55)` or `fontSize: 16` inside every widget.
* **Flutter `ThemeData` only:** Forcing all custom styles into default Material theme slots.

### Why We Chose This
* **Consistency:** If you want to adjust the teal brand accent, you edit one line in `app_colors.dart` instead of hunting down 20 different widgets.
* **Custom Diagnostic Badges:** Standard Material themes do not have built-in slots for semantic diagnostic states (e.g., amber for *Diagnosis in progress*, emerald for *Ready to run*, slate for *Test running*).
* **Reliable Font Fallbacks:** Typography tokens use system font cascades (`Plus Jakarta Sans` -> `-apple-system` -> `SF Pro Display` -> `Roboto` -> `sans-serif`), preventing runtime crashes if network fonts fail to download.

---

## 3. Screen Layout: Scrollability & Viewports

### What We Used
In [home_screen.dart](file:///Users/bro_1332/Documents/AdLumen/lib/screens/home_screen.dart):
```dart
Scaffold(
  body: SafeArea(
    child: Column(
      children: [
        HomeHeader(...), // Pinned at top
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(...), // Scrollable content
          ),
        ),
      ],
    ),
  ),
  bottomNavigationBar: AdLumenBottomNav(...), // Pinned at bottom
)
```

### Alternate Options
* **`ListView` / `ListView.builder`:** A scrolling list that lazily builds items.
* **Unconstrained `Column` without scrolling:** Placing all widgets in a bare `Column`.

### Why We Chose This
* **Preventing Overflow Errors (`RenderFlex overflowed`):** A plain `Column` cannot scroll. On smaller phones, the content would exceed screen height and throw yellow-and-black striped overflow errors.
* **Heterogeneous Content:** `ListView.builder` is built for lists of hundreds of identical items. The Home screen is a dashboard with diverse sections (greeting, big card, recent cases, help card). Combining `Expanded` + `SingleChildScrollView` + `Column` provides natural scrolling while keeping the header and bottom bar fixed.
* **`SafeArea`:** Keeps content from overlapping phone notches, camera dynamic islands, and home indicator bars.

---

## 4. Clickable Buttons Without Navigation

### What We Used
Every interactive element has an active gesture handler with an empty callback (`() {}`):
* Profile Avatar in `HomeHeader`: `onProfileTap: () {}`
* "Start a Diagnosis" in `GuidedInvestigationCard`: `onStartDiagnosis: () {}`
* "View all" in Recent Cases: `onTap: () {}`
* Action buttons on each `RecentCaseCard`: `onActionTap: () {}`
* Bottom navigation tabs in `AdLumenBottomNav`: `onTabSelected: (index) { setState(() { _selectedTab = index; }); }`

### Alternate Options
* **Omitting callbacks (`null`):** In Flutter, passing `onPressed: null` disables buttons, greying them out and disabling touch animations.
* **Full Route Navigation:** Using `Navigator.push(...)` to open new screens.

### Why We Chose This
* **Tactile Feedback:** Providing a non-null callback ensures buttons show visual touch ink ripples and active scaling animations so you can verify they are responsive and clickable without leaving the screen.
* **Bottom Bar Tab State:** Tapping the "Home" or "History" tab updates `_selectedTab` locally via `setState`, changing the active icon and color without navigating to any new screen.

---

## 5. Status Badges & Preview Transparency

### What We Used
In [recent_case_card.dart](file:///Users/bro_1332/Documents/AdLumen/lib/widgets/recent_case_card.dart):
* Semantic status pills:
  * 🟡 Amber: *Diagnosis in progress*
  * 🟢 Emerald: *Ready to run*
  * ⚪ Slate: *Test running*
* Explicit header disclaimer: `(Sample cases shown for preview)`.
* Trust message: *"Self-guided diagnostics • No automated ad changes"*.

### Alternate Options
* Generating fake click-through rates, ROAS, or fabricated analytics.
* Unstyled plain text for status.

### Why We Chose This
* **User Trust:** AdLumen is designed for non-technical small business owners who are cautious about their ad spend. Clearly labeling preview data and reassuring them that no automated ad changes will occur builds confidence.
