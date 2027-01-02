# GasGuard

> **Application ID:** `553`  
> **Platform:** Android / Cross-platform (Flutter)  
> **Latest Release:** `v1.0.0`  
> **Status:** Completed

---

## Description

**GasGuard** is an offline-first gas safety awareness, emergency response, and household readiness mobile application built with Flutter and Material 3. It helps households, elderly residents, children, and commercial kitchen staff prevent gas leaks, recognize warning signs early, and act safely during suspected gas emergencies.

Users can navigate smoothly across **Home**, **Learn**, **Quiz**, and **Profile** tabs, explore illustrated guides and an offline safety handbook, practice real-world emergency scenarios, test their knowledge with multiple-choice quizzes (earning points, ranks, and badges), bookmark favorite topics, search all bundled safety information, and switch the interface between **9 alphabetically ordered languages** (including English, Tamil, Hindi, Malayalam, and Kannada). All core safety guidance works completely offline with local persistence for family emergency plans and contacts.

---

## Objectives

- **Prevent Accidents:** Educate users on LPG, PNG, CNG, Biogas, and Carbon Monoxide (CO) risks and everyday prevention habits.
- **Accelerate Emergency Response:** Provide clear, step-by-step emergency instructions, Do's & Don'ts, and verified helpline numbers (`1906`, `112`).
- **Promote Inclusive Safety:** Offer an Accessibility Emergency Mode with large text, high-contrast controls, and audience-specific guides for kids, elderly users, and workplaces.
- **Reinforce Learning:** Turn passive reading into active practice through interactive quizzes, detailed answer explanations, points, badges, and fictional emergency scenarios.
- **Ensure Offline Reliability:** Keep critical emergency handbooks, checklists, and search available without an internet connection.

---

## Outcomes

- **Comprehensive Safety Hub:** Delivered a complete multi-screen Flutter application covering onboarding, dashboard, safety center, learning library, interactive quizzes, scenario learning, global search, bookmarks, and multilingual settings.
- **Actionable Emergency Tools:** Equipped users with an interactive 6-step emergency leak guide, offline safety handbook, quick reference pocket card, household safety checklist with readiness score, and saved family emergency plan.
- **Gamified Awareness:** Implemented 4 themed multiple-choice quizzes (20 questions), instant answer feedback with full explanations, challenge points, safety ranks, and 4 unlockable badges.
- **Accessible & Multilingual UX:** Supports light/dark/system themes, high-contrast accessibility mode, and 9 alphabetically sorted languages applied reactively through `AppState`.

---

## Key Features

- **Home Dashboard & Safety Status:** Quick-access grid (`Cylinders`, `Alerts`, `Safety Center`, `Usage History`, `Preferences`, `My Profile`) and filterable safety topics with detail bottom sheets.
- **Offline Safety Handbook:** Bundled emergency steps, Do's & Don'ts, India helpline numbers, everyday prevention tips, and post-leak recovery checklist available without internet.
- **Emergency Response Suite:** Interactive 6-step leak guide, Quick Reference Pocket Card, Emergency Do's & Don'ts filterable rules, Emergency Contacts directory (with local custom contacts), Family Emergency Plan, and Accessibility Mode.
- **Safety Learning Hub:** Searchable safety library with progress tracking, Gas Types Guide, Causes of Gas Leaks, Illustrated Warning Signs, Prevention Guide checklist, Myth vs Reality cards, Learning Modules, and Special Awareness guides.
- **Scenario Learning:** 4 fictional gas emergency scenarios with 3 educational response choices each, showing outcomes and safety reasoning.
- **Gas Safety Quizzes & Results:** 4 offline multiple-choice quizzes (5 questions each) featuring live progress tracking, score summaries, correct answers, and detailed explanations for every question.
- **Knowledge Challenge:** Points, safety ranks (`Safety Novice` to `GasGuard Champion`), and unlockable badges for completing quiz challenges.
- **Unified Safety Search:** Search across all safety topics, emergency steps, prevention tips, warning signs, gas types, quizzes, and scenarios with category filters.
- **Bookmarks:** Save, browse, remove, and clear favorite safety topics for quick access.
- **Language Settings:** Alphabetically sorted list of 9 languages (**Bengali, English, Gujarati, Hindi, Kannada, Malayalam, Marathi, Tamil, Telugu**) with native scripts applied immediately via `AppState`.
- **Household Safety Checklist:** Room-by-room inspection audit with custom items, readiness percentage, and save/reset actions.

---

## Technical Workflow

```mermaid
flowchart TD
    A["Splash & Welcome"] --> B["Register / Login"]
    B --> C["MainShell (Home / Learn / Quiz / Profile)"]
    C --> D["Home Dashboard & Safety Center"]
    C --> E["Safety Learning Hub & Scenarios"]
    C --> F["Quiz Hub, Results & Badges"]
    C --> G["Profile, Preferences & Settings"]
    D --> H["Offline Handbook, Checklist & Emergency Tools"]
    G --> I["Language Settings (A-Z) & Theme Mode"]
    C --> J["Unified Safety Search & Bookmarks"]
```

1. **State Management:** `AppState` (`ChangeNotifier`) centralizes active navigation tab, theme mode, accessibility mode, user profile, preferences, completed topics/lessons, bookmarks, custom contacts, household checklist, and selected language.
2. **Persistence:** `SharedPreferences` persists family emergency plans, meeting location, and custom emergency contacts locally on the device.
3. **Navigation:** Named routes registered in `AppRoutes` connect all standalone and nested screens cleanly with `MaterialPageRoute` for detail/player flows.
4. **Offline Content:** Curated static Dart models (`lib/models/`) bundle all emergency steps, guides, quizzes, scenarios, badges, and localized labels directly into the app binary.

---

## Technologies Used

| Category | Technology / Tool |
| --- | --- |
| **Framework & Language** | Flutter, Dart |
| **UI & Design** | Material 3 (`ThemeData`, light/dark/system themes, custom color palette) |
| **State Management** | `ChangeNotifier` (`AppState`) & `ListenableBuilder` |
| **Local Persistence** | `shared_preferences` |
| **Localization** | Custom `AppLanguage` & `AppStrings` (9 languages, A–Z) |
| **Testing & Quality** | `flutter_test`, `flutter analyze` |
| **Version Control** | Git & GitHub |

---

## End Users

- **Households & Families:** Daily LPG/PNG users seeking clear leak prevention habits, safety checklists, and family emergency plans.
- **Children & Elderly Residents:** Users who benefit from simplified guidance, large text, and high-contrast Accessibility Emergency Mode.
- **Commercial Kitchens & Small Businesses:** Cafes and workplaces needing structured emergency response protocols and staff awareness training.
- **Safety Trainers & Students:** Learners practicing gas safety scenarios and testing knowledge via offline quizzes.

---

## Benefits

- **Always Available:** Works 100% offline during emergencies when internet connectivity may be unavailable.
- **Reduces Human Error:** Clear Do's & Don'ts and realistic scenario training help users avoid spark hazards and delayed evacuations.
- **Accessible & Inclusive:** High-contrast layouts, large text mode, and 9 regional languages broaden reach across diverse households.
- **Measurable Readiness:** Household safety checklist percentages, quiz scores, and challenge badges encourage continuous improvement.

---

## Project Structure

```text
.
├── Source-Code/
│   ├── lib/
│   │   ├── core/constants/     # Spacing, radius, app metadata
│   │   ├── models/             # Safety guides, quizzes, scenarios, badges, languages
│   │   ├── providers/          # AppState (ChangeNotifier)
│   │   ├── routes/             # Named route registry (AppRoutes)
│   │   ├── screens/            # Auth, Dashboard, Learn, Quiz, Safety, Search, Settings
│   │   ├── theme/              # AppColors & light/dark AppTheme
│   │   ├── utils/              # Form validators
│   │   └── widgets/            # Shared UI components & logo
│   └── test/
│       └── widget_test.dart    # Unit & widget tests
├── apk/                        # Release APK output folder
├── assets/                     # App icons & screenshots
└── README.md                   # Project documentation
```

---

## Getting Started

```bash
cd Source-Code
flutter pub get
flutter run
```

### Run Tests & Static Analysis

```bash
cd Source-Code
flutter analyze
flutter test
```

### Build Release APK

```bash
cd Source-Code
flutter build apk --release
```

---

## Licensing

This project is released for **educational and personal safety awareness purposes** under the **MIT License**.

```text
Copyright (c) 2027 GasGuard (Application ID: 553)

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, subject to the above copyright notice being included
in all copies or substantial portions of the Software.
```
