# PCOS Cycle Tracker — US Market Development Operation Guide

**Document Created**: April 8, 2026  
**Target Market**: United States  
**Minimum iOS**: 17.0  
**Language**: English Only  
**Project Rating**: Gold (85/100) — High-value, achievable

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [US Market Competitor Analysis](#2-us-market-competitor-analysis)
3. [Apple App Store Compliance](#3-apple-app-store-compliance)
4. [Core Features](#4-core-features)
5. [Technical Architecture](#5-technical-architecture)
6. [UI/UX Design Guidelines](#6-uiux-design-guidelines)
7. [Code Generation Rules](#7-code-generation-rules)
8. [Project File Structure](#8-project-file-structure)
9. [Data Model Design](#9-data-model-design)
10. [Implementation Flow](#10-implementation-flow)
11. [Feature-by-Feature Implementation Guide](#11-feature-by-feature-implementation-guide)
12. [Open-Source Integration Strategy](#12-open-source-integration-strategy)
13. [Build & Compilation Verification](#13-build--compilation-verification)
14. [Functional Testing Standards](#14-functional-testing-standards)
15. [UI Acceptance Criteria](#15-ui-acceptance-criteria)
16. [App Store Submission Checklist](#16-app-store-submission-checklist)

---

## 1. Project Overview

### 1.1 Product Positioning

**PCOS Cycle Tracker** is an iOS application purpose-built for women with Polycystic Ovary Syndrome (PCOS). Unlike conventional period trackers that rely on 28-day cycle predictions, this app **does not predict** — it focuses on **recording real data + generating medical reports**, providing PCOS patients with a simple, private, and clinically useful tool.

### 1.2 Core Principles

| Principle | Implementation |
|-----------|---------------|
| **100% Local Storage** | All data stored in on-device Core Data SQLite; zero cloud |
| **Zero Network Permission** | App never requests network access; physical data isolation |
| **Zero External Integration** | No HealthKit, no Apple Health sync, no third-party APIs |
| **Zero Account System** | No registration, no login, no user data collection |
| **Zero Analytics** | No usage tracking, no telemetry, no crash reporting to third parties |

### 1.3 Why Not Predict Cycles?

PCOS cycles are inherently irregular. Predictions mislead users:
- Cycle lengths range from 21 to 60+ days, making prediction unreliable
- Failed predictions erode user trust
- Users need **recorded history + pattern discovery + medical data**, not guesses

### 1.4 Market Opportunity

| Metric | Value |
|--------|-------|
| US PCOS Patients | ~5 million |
| Global PCOS Patients | ~116 million |
| Pricing Model | One-time purchase $9.99 (no subscription) |
| Estimated Year-1 Users | 10,000–20,000 |
| Potential Year-1 Revenue | $70,000–$140,000 (after Apple 30%) |

---

## 2. US Market Competitor Analysis

### 2.1 Direct Competitors

| App | Strengths | Weaknesses | Our Advantage |
|-----|-----------|------------|---------------|
| **Flo** | Large user base, AI predictions, content library | Requires account, cloud storage, subscription ($30/yr), 28-day model fails for PCOS | No account, local-only, PCOS-specific, one-time price |
| **Clue** | Science-backed, clean UI, cycle predictions | Subscription model, data sharing concerns, generic model | No subscription, zero data sharing, no prediction |
| **Ovia Health** | Fertility focus, health insights | Complex UI, account required, data collection | Simple UI, no account, privacy-first |
| **Glow** | Community features, ovulation tracking | Account required, ads, data privacy concerns | No ads, no community (MVP), absolute privacy |
| **Period Tracker by GP** | Simple, free | Outdated UI, no PCOS features, no medical reports | Modern UI, PCOS-specific, PDF reports |

### 2.2 PCOS-Specific Competitors

| App | Strengths | Weaknesses | Our Advantage |
|-----|-----------|------------|---------------|
| **mySysters** | PCOS community, symptom tracking | Subscription, account required, UI dated | One-time price, modern UI, no account |
| **PCOS Diet** | Nutrition guidance | Not a cycle tracker, subscription | Cycle tracking + symptoms + reports |
| **OvaCare (GitHub)** | LSTM prediction, symptom checker | Web app, not native iOS, requires server | Native iOS, offline, no server |

### 2.3 Competitive Positioning

```
Our Unique Value Proposition:
┌─────────────────────────────────────────────────────┐
│  "The only PCOS tracker that is:                     │
│   • 100% private (no network, no account)            │
│   • Medical-report ready (PDF for your doctor)       │
│   • PCOS-first (not a generic tracker with PCOS add) │
│   • One-time purchase (no subscription fatigue)"     │
└─────────────────────────────────────────────────────┘
```

### 2.4 Key Differentiators for US Market

1. **Privacy as a Feature**: After Flo's 2021 data-sharing scandal, US users are highly sensitive about health data privacy. Our "zero network" approach is a selling point.
2. **Medical Report Generation**: No competitor offers a one-tap PDF report for doctor visits — this is our killer feature.
3. **PCOS-First Design**: Every UI element and data model is designed for irregular cycles, not retrofitted from a 28-day model.
4. **One-Time Pricing**: Subscription fatigue is real. $9.99 one-time beats $30/year.

---

## 3. Apple App Store Compliance

### 3.1 App Store Review Guidelines — Health/Medical Category

| Guideline | Requirement | Our Compliance |
|-----------|-------------|----------------|
| **1.4.1** | Apps providing medical info must clearly state they are NOT a substitute for professional medical advice | Include disclaimer in onboarding and app description |
| **1.4.2** | Health apps must be from recognized institutions or the data must be validated | We only record user-entered data; no AI diagnosis |
| **2.1** | App must be complete and functional | All 5 core features must be fully working |
| **5.1.1** | Apps collecting user data must have a privacy policy | Provide privacy policy URL (hosted on GitHub Pages) |
| **5.1.2** | Health data requires explicit user consent | No data collection at all — zero consent needed |
| **5.1.3** | Apps must not share health data with third parties | Zero network = zero sharing |
| **6.3** | Apps should not spam the App Store | Single, focused app |

### 3.2 Required App Store Metadata

| Item | Content |
|------|---------|
| **App Name** | PCOS Cycle Tracker |
| **Subtitle** | Private Period & Symptom Log |
| **Primary Category** | Medical |
| **Secondary Category** | Health & Fitness |
| **Age Rating** | 4+ (no objectionable content) |
| **Privacy Policy URL** | Required — host on GitHub Pages |
| **Support URL** | Required — GitHub Issues page |

### 3.3 Info.plist Required Keys

| Key | Value |
|-----|-------|
| `NSCameraUsageDescription` | "PCOS Cycle Tracker needs camera access to photograph LH test strips." |
| `NSPhotoLibraryUsageDescription` | "PCOS Cycle Tracker needs photo library access to attach LH test strip images." |
| `ITSAppUsesNonExemptEncryption` | `NO` (avoid export compliance delay) |

### 3.4 Medical Disclaimer (Required in App)

```
DISCLAIMER: PCOS Cycle Tracker is a data recording tool only. 
It does not provide medical advice, diagnosis, or treatment recommendations. 
Always consult a qualified healthcare provider for medical decisions. 
The information recorded in this app is intended to help you share 
accurate data with your healthcare team.
```

### 3.5 Privacy Policy Requirements

The privacy policy must clearly state:
- No personal data is collected
- No data is transmitted off-device
- No third-party analytics or advertising SDKs are used
- No account or registration is required
- All data is stored locally using Core Data
- Data deletion is available via the Settings screen

---

## 4. Core Features

### 4.1 Feature List (5 Core Features Only)

#### Feature 1: Cycle Tracking
- Calendar view with period start/end date marking
- Tap date → select "Period Start" or "Period End"
- Auto-calculate cycle length and period length
- Historical cycle list
- **No prediction** — only actual recorded data

#### Feature 2: PCOS Symptom Tracking
- Track 6 PCOS-specific symptoms with severity (1–5 scale):
  - Hirsutism (excess hair growth)
  - Acne (face/back breakouts)
  - Weight Change (gain or loss)
  - Mood Swings (anxiety, depression, irritability)
  - Hair Loss (thinning at crown)
  - Dark Skin Patches (neck, underarms)
- Symptom calendar view and frequency statistics

#### Feature 3: LH Test Recording
- Record LH test strip results: Strong Positive, Weak Positive, Negative
- Attach test strip photo (PhotosUI)
- Optional notes per test
- LH test timeline and trend chart

#### Feature 4: Data Visualization
- Cycle length trend chart (SwiftUI Charts)
- Symptom frequency bar chart
- LH test result trend line chart
- All charts use native SwiftUI Charts (iOS 16+)

#### Feature 5: Medical Report Generation
- Generate PDF report for doctor visits using PDFKit
- Report includes: patient info, cycle history table, symptom statistics, LH test timeline, doctor notes area
- Export via iOS share sheet (print, email, AirDrop)

### 4.2 Explicitly Excluded Features

| Feature | Reason for Exclusion |
|---------|---------------------|
| Cycle Prediction | PCOS cycles are unpredictable; prediction misleads users |
| AI Analysis | Simple data statistics suffice; no ML needed |
| Cloud Sync | Privacy risk; contradicts core principle |
| HealthKit Integration | Adds permission friction; data leakage risk |
| Community/Social | Increases complexity; not MVP |
| Account System | Lowers barrier to entry; no data to protect |
| Health Advice | Legal liability; not a medical device |
| Exercise/Diet Tracking | Too complex; not core need |
| Apple Watch App | MVP stage; future consideration |

---

## 5. Technical Architecture

### 5.1 Technology Stack (100% Apple Native, Zero Third-Party Dependencies)

| Layer | Technology | Rationale |
|-------|-----------|-----------|
| UI Framework | SwiftUI | Declarative, fast development, concise code |
| Data Storage | Core Data | Native ORM, local SQLite, privacy-safe |
| Data Visualization | SwiftUI Charts | Native chart framework (iOS 16+), no third-party lib |
| PDF Generation | PDFKit | Native PDF framework, no third-party lib |
| Image Handling | PhotosUI | Native image picker, proper permission management |
| Architecture | MVVM | Separation of concerns, testable |
| Language | Swift 5.9+ | Modern, safe, performant |
| Minimum iOS | 17.0 | Latest APIs, no legacy support burden |

### 5.2 Why iOS 17 Minimum

- Access to latest SwiftUI APIs (`@Observable`, `#Preview`, `ScrollView` improvements)
- SwiftUI Charts is mature and stable
- `Observable` macro replaces `ObservableObject` for cleaner code
- No need for iOS 16/15 compatibility workarounds
- Targeting US market where device adoption of iOS 17+ is >85%

### 5.3 Why No HealthKit

1. **Privacy Priority** — HealthKit data is highly sensitive; users may refuse permission
2. **Permission Friction** — Extra HealthKit permission request increases user drop-off
3. **Feature Redundancy** — Core Data local storage is sufficient
4. **Complexity Reduction** — Avoid data mapping, error handling, API change maintenance
5. **Data Isolation** — Complete separation from any external health ecosystem

### 5.4 Architecture Diagram

```
┌─────────────────────────────────────────────────┐
│                   Views (SwiftUI)                │
│  ┌──────────┐ ┌──────────┐ ┌──────────────────┐ │
│  │CycleView │ │Symptom   │ │LHTestView        │ │
│  │          │ │View      │ │                  │ │
│  └────┬─────┘ └────┬─────┘ └────┬─────────────┘ │
│       │            │            │                │
│  ┌────┴────┐ ┌─────┴────┐ ┌────┴──────┐        │
│  │Analytics│ │Report    │ │Settings   │        │
│  │View     │ │View      │ │View       │        │
│  └────┬────┘ └────┬─────┘ └────┬──────┘        │
├───────┼───────────┼────────────┼────────────────┤
│       │    ViewModels (MVVM)  │                │
│  ┌────┴────┐ ┌────┴─────┐ ┌───┴───────┐       │
│  │CycleVM  │ │SymptomVM │ │LHTestVM   │       │
│  └────┬────┘ └────┬─────┘ └───┬───────┘       │
│       │           │           │                │
│  ┌────┴───────────┴───────────┴──────┐        │
│  │        Services Layer             │        │
│  │  PersistenceController            │        │
│  │  PDFGenerator                     │        │
│  │  ImageManager                     │        │
│  └────────────┬──────────────────────┘        │
├───────────────┼────────────────────────────────┤
│               │   Core Data (SQLite)           │
│  ┌────────────┴──────────────────────┐        │
│  │  CycleEntry | Symptom | LHTest   │        │
│  │  (Local On-Device Storage Only)   │        │
│  └───────────────────────────────────┘        │
└─────────────────────────────────────────────────┘
```

---

## 6. UI/UX Design Guidelines

### 6.1 US Market Design Trends (2025–2026)

Based on analysis of top US health apps (Flo, Clue, Ovia, Apple Health, MyFitnessPal):

| Trend | Description | Our Implementation |
|-------|-------------|-------------------|
| **Minimalism** | Clean layouts, generous whitespace, focused content | Each screen serves one primary purpose |
| **Card-based UI** | Rounded-corner cards with subtle shadows | All data displayed in cards with 12pt corner radius |
| **SF Symbols** | Apple's icon system for consistency | Use SF Symbols exclusively for all icons |
| **System Typography** | SF Pro font family, dynamic type | Use `.system` font, respect Dynamic Type |
| **Muted Color Palette** | Soft, clinical colors; avoid saturated tones | Teal/coral accent palette (see 6.2) |
| **Dark Mode** | Full dark mode support required | Use semantic colors, `@Environment(\.colorScheme)` |
| **Accessibility** | VoiceOver, Reduce Motion, High Contrast | All views must pass accessibility audit |
| **Tab Navigation** | Bottom tab bar with 4–5 items | 5-tab layout matching core features |
| **Swipe Actions** | Swipe-to-delete for list items | Use `.swipeActions` modifier |
| **Haptic Feedback** | Subtle haptics for key interactions | Use `UIImpactFeedbackGenerator` for confirmations |

### 6.2 Color Palette (US Health App Standard)

```
Primary Accent:
  Teal:        #2A9D8F  — Primary actions, active states, cycle tracking
  Coral:       #E76F51  — Period markers, important alerts
  Lavender:    #7C6FA0  — Symptom tracking accent
  Ocean Blue:  #457B9D  — LH test tracking accent
  Sage Green:  #588B76  — Reports and data visualization

Neutral Colors:
  Background:  #F8F9FA (Light) / #1C1C1E (Dark)
  Card:        #FFFFFF (Light) / #2C2C2E (Dark)
  Text Primary:   #1A1A2E (Light) / #F5F5F7 (Dark)
  Text Secondary: #6C757D (Light) / #8E8E93 (Dark)
  Border:      #E9ECEF (Light) / #38383A (Dark)

Semantic Colors:
  Success:     #28A745
  Warning:     #FFC107
  Error:       #DC3545
  Info:        #17A2B8
```

**Rationale**: The teal/coral palette is used by modern US health apps (similar to Clue's coral and Ovia's teal). It avoids the overly feminine pink/purple that can feel patronizing, while remaining warm and approachable. This palette also works well in both light and dark modes.

### 6.3 Typography

| Style | Font | Size | Weight |
|-------|------|------|--------|
| Large Title | `.system` | 34pt | .bold |
| Title 1 | `.system` | 28pt | .bold |
| Title 2 | `.system` | 22pt | .bold |
| Title 3 | `.system` | 20pt | .semibold |
| Headline | `.system` | 17pt | .semibold |
| Body | `.system` | 17pt | .regular |
| Callout | `.system` | 16pt | .regular |
| Subheadline | `.system` | 15pt | .regular |
| Footnote | `.system` | 13pt | .regular |
| Caption | `.system` | 12pt | .regular |

All text must support Dynamic Type. Use `@ScaledMetric` for spacing tied to font size.

### 6.4 Spacing & Layout

| Element | Value |
|---------|-------|
| Screen padding | 16pt horizontal |
| Card padding | 16pt |
| Card corner radius | 12pt |
| Card shadow | 2pt blur, 0.5 opacity |
| Section spacing | 24pt |
| Item spacing in list | 8pt |
| Button height | 48pt minimum |
| Tab bar height | 49pt (system default) |
| Navigation bar | Large title style |

### 6.5 Screen-by-Screen Design Specifications

#### Screen 1: Main Tab View
- 5 tabs at bottom: Cycle, Symptoms, LH Test, Reports, Settings
- Tab icons: calendar, heart.text.square, drop.fill, chart.bar.doc.horizontal, gearshape
- Active tab uses teal accent color
- Each tab has its own navigation stack

#### Screen 2: Cycle Tracking View
- **Top**: Month navigation header (< April 2026 >) with chevron buttons
- **Middle**: Calendar grid showing current month
  - Period days marked with coral dots
  - Selected date highlighted with teal circle
  - Weekday headers: S M T W T F S
- **Bottom**: "Log Period" floating action button (coral, rounded, 48pt height)
- **List**: Historical cycles below calendar in card format
  - Each card shows: start date → end date, cycle length, period length
  - Swipe left to delete

#### Screen 3: Symptom Tracking View
- **Top**: Symptom frequency bar chart (SwiftUI Charts, last 30 days)
- **Middle**: "Log Symptom" floating action button (lavender, rounded)
- **Bottom**: Recent symptom log in card list
  - Each card: symptom icon + name, date, severity stars (1–5)
  - Swipe left to delete
- **Add Sheet**: 
  - Symptom picker (6 types with icons)
  - Severity slider (1–5 with star display)
  - Date picker
  - Optional notes text field
  - Save / Cancel buttons

#### Screen 4: LH Test Recording View
- **Top**: LH test result trend line chart (ocean blue)
- **Middle**: "Log LH Test" floating action button (ocean blue, rounded)
- **Bottom**: Test result list with photo thumbnails
  - Each card: photo thumbnail (60x60), result badge, date, notes indicator
  - Swipe left to delete
- **Add Sheet**:
  - Date picker
  - Result picker (Strong Positive / Weak Positive / Negative)
  - Photo picker (PhotosUI)
  - Optional notes
  - Save / Cancel buttons

#### Screen 5: Reports & Analytics View
- **Section 1**: Cycle Trends — line chart of cycle lengths over time
- **Section 2**: Symptom Summary — horizontal bar chart of symptom frequency
- **Section 3**: LH Test Timeline — point chart of test results
- **Bottom**: "Generate Medical Report" button (sage green, full-width)
- **Report Flow**: Patient info form → PDF preview → Share sheet

#### Screen 6: Settings View
- **Section 1**: App Info (version, build)
- **Section 2**: Appearance (theme: System/Light/Dark, accent color)
- **Section 3**: Data Management
  - Export Data (JSON)
  - Delete All Data (with confirmation alert)
- **Section 4**: Legal
  - Privacy Policy (in-app web view)
  - Medical Disclaimer
  - Terms of Use
- **Section 5**: About
  - App website
  - Contact / Support

### 6.6 Onboarding Flow (First Launch Only)

```
Screen 1: Welcome
  "Track your cycle. Your way."
  Subtitle: "Built for PCOS. 100% private. No predictions — just your real data."
  [Get Started] button

Screen 2: Privacy Promise
  "Your data stays on your device."
  Checklist:
  ✓ No account required
  ✓ No cloud storage
  ✓ No data sharing
  ✓ No network access
  [Continue] button

Screen 3: Medical Disclaimer
  "This app is a data recording tool only."
  Disclaimer text (scrollable)
  [I Understand] button

Screen 4: Quick Start
  "Ready to log your first period?"
  [Log Now] → navigates to Cycle tab
  [Maybe Later] → navigates to Cycle tab
```

### 6.7 Accessibility Requirements

| Requirement | Implementation |
|-------------|---------------|
| VoiceOver | All interactive elements have `.accessibilityLabel()` and `.accessibilityHint()` |
| Dynamic Type | All text uses system fonts; layouts adapt with `@ScaledMetric` |
| High Contrast | Use semantic colors; test with Increase Contrast setting |
| Reduce Motion | Respect `@Environment(\.accessibilityReduceMotion)`; disable animations |
| Color Blindness | Never use color alone to convey information; always pair with icon/text |
| Switch Control | All interactive elements are focusable; logical focus order |

---

## 7. Code Generation Rules

These rules MUST be followed during all code generation. They are non-negotiable.

### Rule 1: Single Responsibility Module Principle

**Each feature = one module. Each file = one responsibility.**

- **Single Responsibility**: Each Swift file should contain one primary type (struct, class, enum). Companion extensions may live in the same file if they directly extend that type.
- **High Cohesion, Low Coupling**: Related code stays together; modules communicate through protocols and published properties, not direct references.
- **Clear Naming**: File names must semantically match their content.
  - ✅ `CycleViewModel.swift` contains `CycleViewModel`
  - ✅ `SymptomGridView.swift` contains `SymptomGridView`
  - ❌ `Helpers.swift` containing 5 unrelated functions
- **Semantic File Structure**: Directory names reflect feature domains.

```
Views/
├── Cycle/           ← Cycle tracking UI
├── Symptoms/        ← Symptom tracking UI
├── LHTest/          ← LH test recording UI
├── Reports/         ← Analytics & PDF reports
├── Settings/        ← App settings
└── Shared/          ← Reusable components
```

### Rule 2: Code Reuse & Minimal Code Principle

- **Reuse First**: Before writing new code, check if an existing module already provides the needed functionality.
- **Three-Strike Rule for Abstraction**: Abstract only when a pattern appears 3 times. Do not prematurely abstract.
  - 1st occurrence: Write inline
  - 2nd occurrence: Write inline (may be similar to 1st)
  - 3rd occurrence: Extract into shared utility
- **Merge Similar Code**: If new code is functionally identical to existing code, merge them into a single implementation.
- **Avoid Duplication**: DRY (Don't Repeat Yourself), but do not over-abstract.

**Examples from CycleOne to Reuse**:
| CycleOne Module | Reuse Strategy |
|----------------|----------------|
| `PersistenceController` | Adapt for PCOS data model (add Symptom, LHTestResult entities) |
| `ThemeManager` | Reuse as-is for theme switching |
| `CalendarView` | Extend with PCOS-specific period markers |
| `CycleEngine` | Adapt: remove prediction, add cycle length calculation for irregular cycles |
| `ExportService` | Extend to generate PDF medical reports |
| `Date+Extensions` | Reuse as-is |
| `Color+Theme` | Extend with PCOS-specific accent colors |

### Rule 3: Clean Code & Deprecated Code Removal

When new code replaces old code or modules:

1. **Mark as Deprecated**: Add `@available(*, deprecated, message: "Replaced by X. Remove after verification.")` to the old code.
2. **Verify No Impact**: Build and test to confirm nothing references the deprecated code.
3. **Delete**: Remove the deprecated code entirely.
4. **Commit Message**: Include cleanup scope in the commit message.

```
Commit message format:
refactor: remove deprecated CycleEngine.predictNextPeriodStart()
- Replaced by CycleCalculator.calculateCycleLength()
- Verified: no references remain in codebase
- Cleanup scope: Services/CycleEngine.swift
```

**Rules**:
- Never leave commented-out code in production files
- Never leave `// TODO` or `// FIXME` without a linked issue
- Remove unused imports immediately
- Remove unused variables and functions immediately
- If a file becomes empty after cleanup, delete the file

### Rule 4: Leverage Open-Source Projects

- **Secondary Development**: When a GitHub project provides relevant functionality, build on top of it rather than reimplementing.
- **Integration Over Rewrite**: If an open-source module can be adapted (even partially), integrate and extend it.
- **License Compliance**: Verify license compatibility before integrating. CycleOne uses MIT license — fully compatible.
- **Attribution**: Include open-source attribution in Settings > About.

**Priority Order for Implementation**:
1. Reuse/adapt existing CycleOne code
2. Extend CycleOne modules for PCOS-specific needs
3. Write new code only when no existing code can be adapted

### Rule 5: Apple Native Code Priority

- **SwiftUI over UIKit**: Use SwiftUI for all new views. Use `UIViewRepresentable` only when SwiftUI cannot achieve the result (e.g., PDFKit view).
- **Core Data over Third-Party ORM**: Use Core Data for persistence. No Realm, no GRDB, no SQLite.swift.
- **SwiftUI Charts over Third-Party Charts**: Use native Charts framework. No DGCharts, no Charts framework.
- **PDFKit over Third-Party PDF**: Use PDFKit. No PSPDFKit, no TPPDF.
- **PhotosUI over Third-Party Image Pickers**: Use `PhotosPicker`. No Kingfisher, no AlamofireImage.
- **If converting non-native projects**: OvaCare (Python/Flask) and Ovarious (Flutter/Dart) must be fully rewritten in SwiftUI. Do not attempt hybrid approaches.

---

## 8. Project File Structure

```
PCOS Cycle/
├── PCOS Cycle/
│   ├── App/
│   │   ├── PCOS_CycleApp.swift          ← @main entry point
│   │   └── AppDelegate.swift            ← Optional: handle Core Data migration
│   │
│   ├── Core/
│   │   ├── Extensions/
│   │   │   ├── Date+Extensions.swift     ← Date formatting, calculations
│   │   │   ├── Color+Theme.swift         ← Semantic color extensions
│   │   │   └── View+Extensions.swift     ← Reusable view modifiers
│   │   ├── Persistence/
│   │   │   ├── PCOS_Cycle.xcdatamodeld   ← Core Data model
│   │   │   └── PersistenceController.swift ← Core Data stack
│   │   └── Theming/
│   │       └── ThemeManager.swift         ← Theme & accent color management
│   │
│   ├── Models/
│   │   ├── CycleEntry+Extensions.swift   ← CycleEntry computed properties
│   │   ├── Symptom+Extensions.swift      ← Symptom enums & computed properties
│   │   ├── LHTestResult+Extensions.swift ← LHTestResult enums & computed properties
│   │   └── PatientInfo.swift             ← PDF report patient info struct
│   │
│   ├── ViewModels/
│   │   ├── CycleViewModel.swift          ← Cycle tracking logic
│   │   ├── SymptomViewModel.swift        ← Symptom tracking logic
│   │   ├── LHTestViewModel.swift         ← LH test recording logic
│   │   ├── AnalyticsViewModel.swift      ← Data aggregation for charts
│   │   └── ReportViewModel.swift         ← PDF generation logic
│   │
│   ├── Views/
│   │   ├── Cycle/
│   │   │   ├── CycleView.swift           ← Main cycle tracking screen
│   │   │   ├── CalendarGridView.swift    ← Month calendar grid
│   │   │   ├── CycleEntryCard.swift      ← Single cycle history card
│   │   │   └── LogPeriodSheet.swift      ← Period start/end logging
│   │   ├── Symptoms/
│   │   │   ├── SymptomView.swift         ← Main symptom tracking screen
│   │   │   ├── SymptomGridView.swift     ← Symptom type selection grid
│   │   │   ├── SymptomEntryCard.swift    ← Single symptom log card
│   │   │   ├── AddSymptomSheet.swift     ← Add symptom form
│   │   │   └── SymptomFrequencyChart.swift ← Bar chart
│   │   ├── LHTest/
│   │   │   ├── LHTestView.swift          ← Main LH test screen
│   │   │   ├── LHTestEntryCard.swift     ← Single test result card
│   │   │   ├── AddLHTestSheet.swift      ← Add LH test form
│   │   │   └── LHTestTrendChart.swift    ← Trend line chart
│   │   ├── Reports/
│   │   │   ├── ReportsView.swift         ← Analytics & reports screen
│   │   │   ├── CycleTrendChart.swift     ← Cycle length line chart
│   │   │   ├── MedicalReportView.swift   ← PDF generation & preview
│   │   │   └── PatientInfoForm.swift     ← Patient info input
│   │   ├── Settings/
│   │   │   ├── SettingsView.swift        ← Main settings screen
│   │   │   ├── AppearanceSettings.swift  ← Theme & accent color
│   │   │   ├── DataManagementView.swift  ← Export & delete data
│   │   │   └── AboutView.swift           ← App info & legal
│   │   ├── Onboarding/
│   │   │   ├── OnboardingView.swift      ← First-launch onboarding
│   │   │   └── PrivacyPromiseView.swift  ← Privacy explanation
│   │   └── Shared/
│   │       ├── MainTabView.swift         ← Root tab navigation
│   │       ├── FloatingActionButton.swift ← Reusable FAB component
│   │       ├── CardContainer.swift        ← Reusable card wrapper
│   │       ├── SeverityStarView.swift     ← 1–5 star severity display
│   │       ├── EmptyStateView.swift       ← No-data placeholder
│   │       └── SectionHeaderView.swift    ← Section title component
│   │
│   ├── Services/
│   │   ├── CycleCalculator.swift         ← Cycle length calculations (no prediction)
│   │   ├── PDFGenerator.swift            ← PDF report generation
│   │   └── ImageManager.swift            ← LH test photo compression & storage
│   │
│   ├── Resources/
│   │   ├── Assets.xcassets               ← App icon, colors, images
│   │   ├── PrivacyPolicy.html            ← In-app privacy policy
│   │   └── en.lproj/
│   │       └── Localizable.strings       ← English localization strings
│   │
│   └── Supporting/
│       ├── Info.plist                    ← App configuration & permissions
│       └── PrivacyInfo.xcprivacy         ← Apple privacy manifest
│
├── PCOS CycleTests/                      ← Unit tests
│   ├── CycleCalculatorTests.swift
│   ├── SymptomViewModelTests.swift
│   ├── LHTestViewModelTests.swift
│   ├── PDFGeneratorTests.swift
│   └── PersistenceControllerTests.swift
│
├── PCOS CycleUITests/                    ← UI tests
│   ├── CycleViewUITests.swift
│   ├── SymptomViewUITests.swift
│   ├── LHTestViewUITests.swift
│   └── ReportsViewUITests.swift
│
└── PCOS Cycle.xcodeproj/
```

---

## 9. Data Model Design

### 9.1 Core Data Entities

#### CycleEntry

| Attribute | Type | Optional | Description |
|-----------|------|----------|-------------|
| `id` | UUID | No | Unique identifier |
| `startDate` | Date | No | Period start date |
| `endDate` | Date | Yes | Period end date (nil = ongoing) |
| `cycleLength` | Integer 16 | No | Days since previous period start (0 for first) |
| `periodLength` | Integer 16 | No | Duration of period in days (0 if not ended) |
| `notes` | String | Yes | Optional user notes |
| `createdAt` | Date | No | Record creation timestamp |

#### Symptom

| Attribute | Type | Optional | Description |
|-----------|------|----------|-------------|
| `id` | UUID | No | Unique identifier |
| `type` | String | No | Symptom type key (e.g., "hirsutism") |
| `severity` | Integer 16 | No | Severity level 1–5 |
| `date` | Date | No | Date of symptom occurrence |
| `notes` | String | Yes | Optional user notes |
| `createdAt` | Date | No | Record creation timestamp |

#### LHTestResult

| Attribute | Type | Optional | Description |
|-----------|------|----------|-------------|
| `id` | UUID | No | Unique identifier |
| `testDate` | Date | No | Date of LH test |
| `result` | String | No | Result key: "strongPositive", "weakPositive", "negative" |
| `imageData` | Binary (External Storage) | Yes | Compressed JPEG of test strip photo |
| `notes` | String | Yes | Optional user notes |
| `createdAt` | Date | No | Record creation timestamp |

### 9.2 Swift Enum Definitions

```swift
enum SymptomType: String, CaseIterable, Identifiable {
    case hirsutism
    case acne
    case weightChange
    case moodSwings
    case hairLoss
    case darkSkinPatches

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .hirsutism: return "Hirsutism"
        case .acne: return "Acne"
        case .weightChange: return "Weight Change"
        case .moodSwings: return "Mood Swings"
        case .hairLoss: return "Hair Loss"
        case .darkSkinPatches: return "Dark Skin Patches"
        }
    }

    var icon: String {
        switch self {
        case .hirsutism: return "person.fill"
        case .acne: return "face.fill"
        case .weightChange: return "scalemass.fill"
        case .moodSwings: return "brain.head.profile.fill"
        case .hairLoss: return "person.crop.circle.fill"
        case .darkSkinPatches: return "circle.grid.3x3.fill"
        }
    }

    var color: Color {
        switch self {
        case .hirsutism: return Color(red: 0.49, green: 0.43, blue: 0.63)
        case .acne: return Color(red: 0.91, green: 0.43, blue: 0.32)
        case .weightChange: return Color(red: 0.93, green: 0.65, blue: 0.20)
        case .moodSwings: return Color(red: 0.27, green: 0.48, blue: 0.62)
        case .hairLoss: return Color(red: 0.58, green: 0.42, blue: 0.35)
        case .darkSkinPatches: return Color(red: 0.45, green: 0.45, blue: 0.50)
        }
    }
}

enum LHTestResultType: String, CaseIterable, Identifiable {
    case strongPositive
    case weakPositive
    case negative

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .strongPositive: return "Strong Positive"
        case .weakPositive: return "Weak Positive"
        case .negative: return "Negative"
        }
    }

    var icon: String {
        switch self {
        case .strongPositive: return "checkmark.circle.fill"
        case .weakPositive: return "circle.lefthalf.filled"
        case .negative: return "xmark.circle.fill"
        }
    }

    var color: Color {
        switch self {
        case .strongPositive: return Color(red: 0.86, green: 0.20, blue: 0.27)
        case .weakPositive: return Color(red: 0.93, green: 0.65, blue: 0.20)
        case .negative: return Color(red: 0.35, green: 0.66, blue: 0.46)
        }
    }

    var numericValue: Int {
        switch self {
        case .strongPositive: return 3
        case .weakPositive: return 2
        case .negative: return 1
        }
    }
}
```

### 9.3 Image Storage Strategy

LH test strip photos are stored as compressed JPEG data in Core Data:
- Use `Binary` attribute type with `Allows External Storage` enabled
- Compress images to JPEG at 0.7 quality before saving
- Maximum image dimensions: 1200x1200 pixels (resize if larger)
- Use `ImageManager` service for compression and resizing

---

## 10. Implementation Flow

### Phase 1: Foundation (Days 1–3)

```
Step 1.1: Set up Core Data model
  → Create PCOS_Cycle.xcdatamodeld with 3 entities
  → Generate NSManagedObject subclasses
  → Implement PersistenceController (adapt from CycleOne)

Step 1.2: Create app entry point
  → Update PCOS_CycleApp.swift with Core Data injection
  → Create MainTabView with 5 tabs

Step 1.3: Implement ThemeManager
  → Port from CycleOne, adapt accent colors for PCOS palette
  → Add teal/coral/lavender/ocean/sage accent options

Step 1.4: Create shared components
  → CardContainer, FloatingActionButton, EmptyStateView
  → SeverityStarView, SectionHeaderView
```

### Phase 2: Cycle Tracking (Days 4–6)

```
Step 2.1: Implement CycleCalculator service
  → calculateCycleLength(from:previous:)
  → calculatePeriodLength(from:to:)
  → NO prediction methods

Step 2.2: Implement CycleViewModel
  → fetchCycleEntries(), markPeriodStart(), markPeriodEnd()
  → deleteCycleEntry(), computed properties for stats

Step 2.3: Build Cycle UI
  → CalendarGridView (month grid with period markers)
  → LogPeriodSheet (date picker for start/end)
  → CycleEntryCard (history card)
  → CycleView (compose all components)

Step 2.4: Test cycle tracking
  → Add period start, add period end, verify calculations
  → Delete entry, verify list updates
  → Test with irregular cycle data (25, 35, 42, 28 days)
```

### Phase 3: Symptom Tracking (Days 7–9)

```
Step 3.1: Implement SymptomViewModel
  → fetchSymptoms(), addSymptom(), deleteSymptom()
  → symptomFrequency(for:), averageSeverity(for:)

Step 3.2: Build Symptom UI
  → SymptomGridView (6 symptom types with icons)
  → AddSymptomSheet (type picker, severity slider, date, notes)
  → SymptomEntryCard (single log card)
  → SymptomFrequencyChart (bar chart)

Step 3.3: Test symptom tracking
  → Add symptoms of each type, verify chart updates
  → Test severity slider range (1–5)
  → Delete symptom, verify chart and list update
```

### Phase 4: LH Test Recording (Days 10–12)

```
Step 4.1: Implement ImageManager service
  → compressImage(_:quality:maxDimension:)
  → resizeImage(_:maxDimension:)

Step 4.2: Implement LHTestViewModel
  → fetchTestResults(), addTestResult(), deleteTestResult()
  → loadImage(from:PhotosPickerItem)

Step 4.3: Build LH Test UI
  → AddLHTestSheet (date, result picker, photo picker, notes)
  → LHTestEntryCard (thumbnail, result badge, date)
  → LHTestTrendChart (line chart with numeric values)

Step 4.4: Test LH test recording
  → Add test with photo, verify image storage
  → Add test without photo, verify placeholder
  → Test all 3 result types
  → Verify trend chart updates
```

### Phase 5: Reports & Analytics (Days 13–16)

```
Step 5.1: Implement AnalyticsViewModel
  → Aggregate data from all 3 entities
  → Compute statistics: avg cycle length, symptom frequency, etc.

Step 5.2: Build Analytics UI
  → CycleTrendChart (line chart of cycle lengths)
  → SymptomSummaryChart (horizontal bar chart)
  → LHTestTimelineChart (point chart)
  → ReportsView (compose all charts)

Step 5.3: Implement PDFGenerator service
  → generateMedicalReport(cycleEntries:symptoms:lhResults:patientInfo:)
  → Sections: Patient Info, Cycle History, Symptom Stats, LH Results, Doctor Notes

Step 5.4: Build Medical Report UI
  → PatientInfoForm (name, age, diagnosis date)
  → PDF preview using PDFKitView (UIViewRepresentable)
  → Share sheet integration

Step 5.5: Test reports
  → Generate PDF with sample data, verify all sections
  → Test share functionality (AirDrop, Mail, Print)
  → Test with empty data (edge case)
```

### Phase 6: Settings & Onboarding (Days 17–18)

```
Step 6.1: Build Settings UI
  → AppearanceSettings (theme, accent color)
  → DataManagementView (export JSON, delete all with confirmation)
  → AboutView (version, privacy policy, disclaimer, attribution)

Step 6.2: Build Onboarding
  → OnboardingView (TabView with 4 pages)
  → PrivacyPromiseView
  → Track first-launch with @AppStorage

Step 6.3: Test settings
  → Switch themes, verify persistence
  → Export data, verify JSON format
  → Delete all data, verify Core Data reset
  → Test onboarding appears only on first launch
```

### Phase 7: Polish & Testing (Days 19–21)

```
Step 7.1: Accessibility audit
  → Add accessibilityLabel to all interactive elements
  → Test with VoiceOver
  → Test with Dynamic Type (largest setting)
  → Test with High Contrast mode
  → Test with Reduce Motion

Step 7.2: Dark mode verification
  → All screens in light and dark mode
  → Verify semantic colors adapt correctly
  → Verify chart colors are readable in both modes

Step 7.3: Edge case testing
  → Empty state (no data entered)
  → Single cycle entry
  → Very long cycle (60+ days)
  → Photo storage limits (many LH test photos)
  → PDF generation with large dataset

Step 7.4: Performance testing
  → Launch time < 2 seconds
  → Calendar scroll smooth (60fps)
  → Chart rendering < 500ms
  → PDF generation < 3 seconds
```

---

## 11. Feature-by-Feature Implementation Guide

### 11.1 Cycle Tracking Implementation

**Key Files**:
- `Services/CycleCalculator.swift` — Business logic
- `ViewModels/CycleViewModel.swift` — State management
- `Views/Cycle/CycleView.swift` — Main screen
- `Views/Cycle/CalendarGridView.swift` — Calendar component
- `Views/Cycle/LogPeriodSheet.swift` — Input form
- `Views/Cycle/CycleEntryCard.swift` — List item

**CycleCalculator Logic**:
```
calculateCycleLength(current: Date, previous: Date) -> Int
  → Returns number of days between two period start dates
  → Returns 0 for the first-ever period entry

calculatePeriodLength(start: Date, end: Date) -> Int
  → Returns number of days from start to end (inclusive)
  → Called when user marks period end
```

**Important**: Do NOT implement any prediction methods. The `CycleEngine.predictNextPeriodStart()` from CycleOne must NOT be ported. Only `isCycleIrregular()` may be adapted as a visual indicator.

**Calendar Grid Implementation**:
- Build custom month grid using `Calendar.current.dateComponents`
- Each day cell shows: date number, period indicator dot (coral), selected state (teal circle)
- Period days are highlighted with coral background
- Swipe or tap arrows to navigate months

**Adapted from CycleOne**:
- `CalendarView.swift` → Refactor into `CalendarGridView.swift`
- `CalendarDayCell.swift` → Adapt for PCOS period markers
- `CycleHeaderView.swift` → Reuse for month navigation

### 11.2 Symptom Tracking Implementation

**Key Files**:
- `Models/Symptom+Extensions.swift` — Enums and computed properties
- `ViewModels/SymptomViewModel.swift` — State management
- `Views/Symptoms/SymptomView.swift` — Main screen
- `Views/Symptoms/AddSymptomSheet.swift` — Input form
- `Views/Symptoms/SymptomFrequencyChart.swift` — Bar chart

**SymptomViewModel Logic**:
```
fetchSymptoms() -> [Symptom]
  → Fetch all symptoms sorted by date descending

addSymptom(type: SymptomType, severity: Int, date: Date, notes: String?)
  → Create new Symptom entity, save to Core Data

deleteSymptom(_ symptom: Symptom)
  → Delete from Core Data

symptomFrequency(for type: SymptomType, in timeRange: DateInterval) -> Int
  → Count occurrences of a symptom type in a date range

averageSeverity(for type: SymptomType) -> Double
  → Average severity across all entries of a type
```

**Chart Implementation**:
- Use `Chart` with `BarMark` for frequency
- X-axis: symptom types (short labels)
- Y-axis: count of occurrences
- Each bar colored by symptom type color

### 11.3 LH Test Recording Implementation

**Key Files**:
- `Models/LHTestResult+Extensions.swift` — Enums and computed properties
- `ViewModels/LHTestViewModel.swift` — State management
- `Views/LHTest/LHTestView.swift` — Main screen
- `Views/LHTest/AddLHTestSheet.swift` — Input form with photo picker
- `Views/LHTest/LHTestTrendChart.swift` — Trend line chart
- `Services/ImageManager.swift` — Photo compression

**LHTestViewModel Logic**:
```
fetchTestResults() -> [LHTestResult]
  → Fetch all results sorted by test date descending

addTestResult(date: Date, result: LHTestResultType, image: UIImage?, notes: String?)
  → Compress image via ImageManager
  → Create LHTestResult entity, save to Core Data

deleteTestResult(_ result: LHTestResult)
  → Delete from Core Data

loadImage(from item: PhotosPickerItem)
  → Async load from PhotosPickerItem, set to @Published property
```

**ImageManager Logic**:
```
compress(_ image: UIImage, quality: CGFloat = 0.7) -> Data?
  → Convert UIImage to JPEG data with compression

resize(_ image: UIImage, maxDimension: CGFloat = 1200) -> UIImage
  → Resize image if width or height exceeds maxDimension
  → Maintain aspect ratio
```

**Photo Picker**:
- Use `PhotosPicker` from PhotosUI framework
- Filter: `.images` only
- Single selection mode
- Display selected image preview in sheet

**Trend Chart**:
- Use `Chart` with `LineMark` and `PointMark`
- X-axis: test dates
- Y-axis: numeric values (1=Negative, 2=Weak Positive, 3=Strong Positive)
- Color points by result type

### 11.4 Reports & Analytics Implementation

**Key Files**:
- `ViewModels/AnalyticsViewModel.swift` — Data aggregation
- `ViewModels/ReportViewModel.swift` — PDF generation coordination
- `Views/Reports/ReportsView.swift` — Main screen
- `Views/Reports/CycleTrendChart.swift` — Line chart
- `Views/Reports/MedicalReportView.swift` — PDF generation flow
- `Views/Reports/PatientInfoForm.swift` — Patient info input
- `Services/PDFGenerator.swift` — PDF creation

**AnalyticsViewModel Logic**:
```
cycleLengths: [Int] — Array of all cycle lengths
averageCycleLength: Double? — Mean cycle length
symptomFrequencies: [SymptomType: Int] — Count per type
symptomAverageSeverities: [SymptomType: Double] — Avg severity per type
lhTestTimeline: [(date: Date, result: LHTestResultType)] — Chronological LH results
```

**PDFGenerator Logic**:
```
generateMedicalReport(
  cycleEntries: [CycleEntry],
  symptoms: [Symptom],
  lhTestResults: [LHTestResult],
  patientInfo: PatientInfo
) -> Data
  → Create PDF using UIGraphicsPDFRenderer
  → Page size: US Letter (8.5 x 11 inches = 612 x 792 points)
  → Sections:
    1. Header: "PCOS Cycle Tracker — Medical Report"
    2. Patient Information: Name, Age, Diagnosis Date, Report Date
    3. Cycle History Table: Start, End, Cycle Length, Period Length
    4. Symptom Statistics: Type, Frequency, Average Severity
    5. LH Test Results: Date, Result, Notes
    6. Doctor Notes: Blank ruled area for physician handwriting
  → Return PDF data for sharing
```

**PatientInfo Struct**:
```
struct PatientInfo {
  var name: String
  var age: Int
  var diagnosisDate: String
}
```

**PDF Preview**:
- Use `PDFView` via `UIViewRepresentable`
- Display generated PDF in-app before sharing
- Share via `UIActivityViewController` wrapped in `UIViewControllerRepresentable`

### 11.5 Settings Implementation

**Key Files**:
- `Views/Settings/SettingsView.swift` — Main settings screen
- `Views/Settings/AppearanceSettings.swift` — Theme & accent
- `Views/Settings/DataManagementView.swift` — Export & delete
- `Views/Settings/AboutView.swift` — Legal & info

**Data Export**:
- Export all Core Data as JSON
- Include: cycle entries, symptoms, LH test results
- Share via iOS share sheet
- Do NOT export LH test photos (too large for JSON)

**Delete All Data**:
- Show confirmation alert: "This will permanently delete all your data. This action cannot be undone."
- On confirm: delete all entities from Core Data
- Reset all @AppStorage values

---

## 12. Open-Source Integration Strategy

### 12.1 CycleOne (Primary Reference)

**Repository**: https://github.com/VoxDroid/CycleOne  
**License**: MIT (fully compatible)  
**Language**: Swift + SwiftUI (native)  
**Status**: Cloned to `/Volumes/ORICO-APFS/app/20260407/PCOS Cycle/CycleOne/`

| Module | File | Reuse Strategy |
|--------|------|---------------|
| Persistence | `PersistenceController.swift` | Adapt: rename to PCOS_Cycle model, add Symptom & LHTestResult entities |
| Theming | `ThemeManager.swift` | Reuse as-is, add PCOS-specific accent colors (teal, coral, sage) |
| Calendar | `CalendarView.swift`, `CalendarDayCell.swift` | Adapt: remove prediction markers, add PCOS period markers |
| Extensions | `Date+Extensions.swift`, `Color+Theme.swift` | Reuse as-is |
| ViewModel | `CycleViewModel.swift` | Adapt: remove prediction logic, add PCOS-specific calculations |
| Engine | `CycleEngine.swift` | Partially adapt: keep `isCycleIrregular()`, remove prediction methods |
| Export | `ExportService.swift` | Extend: add PDF medical report generation |
| Navigation | `MainTabView.swift` | Adapt: 5 tabs instead of 3 |
| Shared | `EmptyStateView.swift`, `PhaseIndicator.swift` | Reuse as-is |

### 12.2 OvaCare (Conceptual Reference Only)

**Repository**: https://github.com/loukhyar/OvaCare---A-PCOS-management-app  
**License**: Check before any code use  
**Language**: Python/Flask (web app) — **Must be fully rewritten in SwiftUI**  
**Status**: Cloned to `/Volumes/ORICO-APFS/app/20260407/PCOS Cycle/OvaCare/`

| What to Reference | How to Use |
|-------------------|-----------|
| PCOS symptom categories | Translate symptom list to English, use as SymptomType enum values |
| Symptom checker UI flow | Understand the user journey, reimplement in SwiftUI |
| Nutrition guide structure | Future feature reference only (not in MVP) |
| LSTM model | Do NOT port — we do not predict cycles |

### 12.3 Ovarious (Conceptual Reference Only)

**Repository**: https://github.com/gauri-chugh/Ovarious_pcosTracker  
**License**: Check before any code use  
**Language**: Flutter/Dart — **Must be fully rewritten in SwiftUI**  
**Status**: Cloned to `/Volumes/ORICO-APFS/app/20260407/PCOS Cycle/Ovarious/`

| What to Reference | How to Use |
|-------------------|-----------|
| PCOS symptom tracking UI | Understand the layout, reimplement in SwiftUI |
| TFLite model | Do NOT port — we do not predict cycles |
| Exercise/yoga recommendations | Future feature reference only (not in MVP) |

### 12.4 Integration Priority

```
Priority 1: CycleOne (Swift native) — Direct code reuse
Priority 2: OvaCare (Python) — Conceptual reference only
Priority 3: Ovarious (Flutter) — Conceptual reference only
```

---

## 13. Build & Compilation Verification

### 13.1 Build Requirements

| Requirement | Value |
|-------------|-------|
| Xcode | 15.0+ |
| Swift | 5.9+ |
| iOS Deployment Target | 17.0 |
| Devices | iPhone only (no iPad, no Mac) |
| Orientations | Portrait only |

### 13.2 Build Verification Steps

```
Step 1: Clean build folder
  → Product → Clean Build Folder (Shift+Cmd+K)

Step 2: Build the project
  → Product → Build (Cmd+B)
  → Expected: 0 errors, 0 warnings

Step 3: Run static analysis
  → Product → Analyze (Shift+Cmd+B)
  → Expected: 0 analyzer issues

Step 4: Run unit tests
  → Product → Test (Cmd+U)
  → Expected: All tests pass

Step 5: Run UI tests
  → Select UI test scheme, run
  → Expected: All UI tests pass

Step 6: Archive for distribution
  → Product → Archive
  → Expected: Archive succeeds, no signing errors
```

### 13.3 Compilation Error Prevention

| Common Error | Prevention |
|-------------|-----------|
| Core Data model mismatch | Regenerate NSManagedObject subclasses after any model change |
| Missing Info.plist keys | Add all required keys before first build |
| SwiftUI preview crash | Ensure all `#Preview` blocks have valid mock data |
| Signing error | Configure Team & Bundle ID in project settings |
| Third-party dependency | Zero third-party dependencies — if any appear, remove them |

### 13.4 Build Configuration

| Setting | Debug | Release |
|---------|-------|---------|
| Optimization | `-Onone` | `-O` |
| Debug Information | DWARF with dSYM | DWARF with dSYM |
| Strip Debug Symbols | No | Yes |
| Strip Swift Symbols | No | Yes |
| Code Signing | Development | Distribution |
| Provisioning Profile | Auto | Manual (App Store) |

---

## 14. Functional Testing Standards

### 14.1 Cycle Tracking Tests

| Test Case | Steps | Expected Result |
|-----------|-------|-----------------|
| TC-CYCLE-001: Mark period start | Tap "Log Period" → Select date → Tap "Period Start" → Save | New cycle entry created with startDate, endDate=nil, cycleLength calculated |
| TC-CYCLE-002: Mark period end | Tap "Log Period" → Select date → Tap "Period End" → Save | Latest open cycle entry updated with endDate, periodLength calculated |
| TC-CYCLE-003: Cycle length calculation | Create 2 period entries 35 days apart | Second entry shows cycleLength=35 |
| TC-CYCLE-004: Period length calculation | Mark start Apr 1, mark end Apr 5 | periodLength=5 |
| TC-CYCLE-005: Delete cycle entry | Swipe left on entry → Tap Delete | Entry removed, list updates |
| TC-CYCLE-006: Calendar period markers | View month with period dates | Coral dots appear on period days |
| TC-CYCLE-007: First period entry | Create very first period entry | cycleLength=0 (no previous to compare) |
| TC-CYCLE-008: Ongoing period | Period started but not ended | Shows "Ongoing" label in orange |
| TC-CYCLE-009: Irregular cycle indicator | Enter cycles of 25, 42, 35 days | Visual indicator shows irregular pattern |

### 14.2 Symptom Tracking Tests

| Test Case | Steps | Expected Result |
|-----------|-------|-----------------|
| TC-SYM-001: Add symptom | Tap "Log Symptom" → Select type → Set severity → Save | Symptom entry created with correct type, severity, date |
| TC-SYM-002: All symptom types | Add one of each of the 6 symptom types | All 6 types appear in list and chart |
| TC-SYM-003: Severity range | Set severity to 1, then 5 | Stars display correctly (1 star, 5 stars) |
| TC-SYM-004: Delete symptom | Swipe left → Delete | Entry removed, chart updates |
| TC-SYM-005: Symptom frequency chart | Add 3 acne, 2 mood entries | Bar chart shows acne=3, mood=2 |
| TC-SYM-006: Optional notes | Add symptom with and without notes | Notes indicator shown only when notes exist |
| TC-SYM-007: Date selection | Change date to past date | Symptom logged on selected date |

### 14.3 LH Test Recording Tests

| Test Case | Steps | Expected Result |
|-----------|-------|-----------------|
| TC-LH-001: Add test without photo | Select date, result, save | Entry created with no image, placeholder shown |
| TC-LH-002: Add test with photo | Select date, result, pick photo, save | Entry created with thumbnail, image stored in Core Data |
| TC-LH-003: All result types | Add Strong Positive, Weak Positive, Negative | Each shows correct icon and color |
| TC-LH-004: Delete test | Swipe left → Delete | Entry removed, chart updates |
| TC-LH-005: Trend chart | Add 5+ tests over time | Line chart shows trend with correct values |
| TC-LH-006: Photo compression | Add large photo (>4MB) | Stored image <500KB, quality acceptable |
| TC-LH-007: Photo picker cancel | Open photo picker, cancel | No crash, no image selected |

### 14.4 Reports & Analytics Tests

| Test Case | Steps | Expected Result |
|-----------|-------|-----------------|
| TC-RPT-001: Cycle trend chart | Enter 5+ cycles | Line chart shows cycle lengths over time |
| TC-RPT-002: Symptom summary chart | Enter symptoms | Horizontal bar chart shows frequency |
| TC-RPT-003: Generate PDF | Fill patient info, tap Generate | PDF preview appears with all sections |
| TC-RPT-004: PDF content accuracy | Generate PDF, review content | All data matches app data, no errors |
| TC-RPT-005: Share PDF | Tap Share, select AirDrop | PDF successfully shared |
| TC-RPT-006: Empty data report | Generate with no data | PDF shows "No data recorded" in each section |
| TC-RPT-007: Patient info validation | Leave name empty, tap Generate | Button disabled or validation error shown |

### 14.5 Settings Tests

| Test Case | Steps | Expected Result |
|-----------|-------|-----------------|
| TC-SET-001: Theme switch | Toggle Light/Dark/System | Theme changes immediately, persists on relaunch |
| TC-SET-002: Accent color | Select different accent colors | Accent color changes across all views |
| TC-SET-003: Export data | Tap Export Data | JSON file generated and shared |
| TC-SET-004: Delete all data | Tap Delete All → Confirm | All data removed, app returns to empty state |
| TC-SET-005: Delete all cancel | Tap Delete All → Cancel | No data deleted |
| TC-SET-006: Privacy policy | Tap Privacy Policy | In-app web view shows privacy policy |

### 14.6 Onboarding Tests

| Test Case | Steps | Expected Result |
|-----------|-------|-----------------|
| TC-ONB-001: First launch | Delete app, reinstall, launch | Onboarding flow appears |
| TC-ONB-002: Complete onboarding | Swipe through all pages, tap Get Started | Main app appears, onboarding never shows again |
| TC-ONB-003: Skip onboarding | Force quit during onboarding, relaunch | Onboarding appears again (not completed) |

---

## 15. UI Acceptance Criteria

### 15.1 Visual Design Acceptance

| Criterion | Standard | Verification Method |
|-----------|----------|-------------------|
| Color palette | Matches Section 6.2 exactly | Visual inspection + color picker tool |
| Typography | SF Pro system font, correct sizes | Visual inspection + Dynamic Type test |
| Spacing | 16pt padding, 12pt corner radius | Screenshot measurement |
| Card design | White/dark card, 12pt radius, subtle shadow | Visual inspection |
| Tab bar | 5 tabs with correct icons and labels | Visual inspection |
| Dark mode | All screens fully functional in dark mode | Toggle dark mode, inspect each screen |
| Light mode | All screens fully functional in light mode | Toggle light mode, inspect each screen |

### 15.2 Interaction Acceptance

| Criterion | Standard | Verification Method |
|-----------|----------|-------------------|
| Tab navigation | All 5 tabs switch correctly | Tap each tab |
| Calendar navigation | Swipe/arrows change month | Test navigation |
| Swipe to delete | Swipe left on list items reveals delete | Test on all list views |
| Button feedback | Visual + haptic feedback on tap | Test all buttons |
| Sheet presentation | Add forms present as sheets, not full-screen | Test all add flows |
| Keyboard handling | Keyboard doesn't obscure text fields | Test all text inputs |

### 15.3 Accessibility Acceptance

| Criterion | Standard | Verification Method |
|-----------|----------|-------------------|
| VoiceOver | All elements have meaningful labels | Navigate with VoiceOver enabled |
| Dynamic Type | Layout adapts to largest text size | Set to XXXL, verify no truncation/overlap |
| High Contrast | All content readable with Increase Contrast | Enable setting, verify |
| Reduce Motion | Animations respect the setting | Enable setting, verify no critical animations |
| Color independence | No information conveyed by color alone | Verify all color-coded info has text/icon |
| Focus order | Logical tab order in forms | Test with keyboard/switch control |

### 15.4 Performance Acceptance

| Criterion | Standard | Verification Method |
|-----------|----------|-------------------|
| Cold launch | < 2 seconds to interactive | Time with Instruments |
| Calendar scroll | 60fps, no jank | Visual inspection + Instruments |
| Chart rendering | < 500ms for 100 data points | Instruments time profiler |
| PDF generation | < 3 seconds for 50 entries | Time with Instruments |
| Memory usage | < 100MB typical, < 200MB peak | Instruments memory profiler |
| Storage | < 50MB app size, < 500MB with data | Check Settings > Storage |

### 15.5 Screen-by-Screen Acceptance Checklist

#### Cycle Tracking Screen
- [ ] Calendar grid displays current month correctly
- [ ] Month navigation works (prev/next arrows, swipe)
- [ ] Period days show coral dot indicators
- [ ] Selected date shows teal highlight
- [ ] "Log Period" button is visible and accessible
- [ ] Log period sheet has start/end options
- [ ] Historical cycles display in card list
- [ ] Swipe-to-delete works on cycle entries
- [ ] Empty state shows when no data
- [ ] Works in both light and dark mode

#### Symptom Tracking Screen
- [ ] Symptom frequency chart displays correctly
- [ ] "Log Symptom" button is visible and accessible
- [ ] Add symptom sheet has all 6 symptom types
- [ ] Severity slider works (1–5 range)
- [ ] Star display matches slider value
- [ ] Date picker works
- [ ] Optional notes field works
- [ ] Recent symptoms display in card list
- [ ] Swipe-to-delete works
- [ ] Works in both light and dark mode

#### LH Test Recording Screen
- [ ] LH test trend chart displays correctly
- [ ] "Log LH Test" button is visible and accessible
- [ ] Add test sheet has date, result, photo, notes
- [ ] Photo picker opens and selects images
- [ ] Selected photo preview shows in sheet
- [ ] Test results display in list with thumbnails
- [ ] Placeholder shown when no photo
- [ ] Swipe-to-delete works
- [ ] Works in both light and dark mode

#### Reports & Analytics Screen
- [ ] Cycle trend chart displays with real data
- [ ] Symptom summary chart displays with real data
- [ ] "Generate Medical Report" button is visible
- [ ] Patient info form validates required fields
- [ ] PDF preview displays generated report
- [ ] Share button opens iOS share sheet
- [ ] PDF contains all sections (patient info, cycles, symptoms, LH, doctor notes)
- [ ] Works in both light and dark mode

#### Settings Screen
- [ ] Theme selector works (System/Light/Dark)
- [ ] Accent color selector works
- [ ] Export Data generates JSON and shares
- [ ] Delete All Data shows confirmation alert
- [ ] Privacy Policy opens in-app
- [ ] Medical Disclaimer is accessible
- [ ] App version is displayed
- [ ] Open-source attribution is present
- [ ] Works in both light and dark mode

#### Onboarding
- [ ] Appears on first launch only
- [ ] All 4 pages display correctly
- [ ] Privacy promise page clearly states no data collection
- [ ] Medical disclaimer is shown
- [ ] "Get Started" completes onboarding
- [ ] Onboarding does not reappear after completion

---

## 16. App Store Submission Checklist

### 16.1 Pre-Submission

- [ ] All 5 core features fully implemented and tested
- [ ] All functional tests pass (Section 14)
- [ ] All UI acceptance criteria met (Section 15)
- [ ] No compiler warnings
- [ ] No analyzer issues
- [ ] Memory leaks checked with Instruments
- [ ] App icon designed (1024x1024)
- [ ] Launch screen configured
- [ ] Privacy policy hosted at public URL
- [ ] Support URL configured (GitHub Issues)
- [ ] Medical disclaimer present in app and description

### 16.2 App Store Connect Configuration

| Field | Value |
|-------|-------|
| App Name | PCOS Cycle Tracker |
| Bundle ID | com.yourcompany.pcoscycletracker |
| Primary Language | English |
| Category | Medical |
| Secondary Category | Health & Fitness |
| Age Rating | 4+ |
| Price | $9.99 |
| Availability | United States only (initially) |

### 16.3 App Store Description (English)

```
PCOS Cycle Tracker — Your Private Period & Symptom Log

Built specifically for women with PCOS. No predictions. No cloud. No account. Just your real data.

WHY PCOS CYCLE TRACKER?

• 100% PRIVATE — All data stays on your device. No cloud storage. No network access. Zero data sharing.
• NO PREDICTIONS — PCOS cycles are unpredictable. We record your real data, not guesses.
• MEDICAL REPORTS — Generate a PDF report for your doctor in one tap. Share via AirDrop, email, or print.
• PCOS-SPECIFIC — Track the symptoms that matter: hirsutism, acne, weight changes, mood swings, hair loss, and dark skin patches.
• LH TEST LOGGING — Record your LH test strip results with photos and track trends over time.
• ONE-TIME PURCHASE — $9.99 once. No subscription. No ads. No in-app purchases.

FEATURES:

Cycle Tracking
Log period start and end dates. See your actual cycle history — no misleading predictions.

Symptom Tracking
Track 6 PCOS-specific symptoms with severity levels. View frequency charts and patterns.

LH Test Recording
Log LH test strip results with photos. Track trends over time to share with your doctor.

Data Visualization
See cycle length trends, symptom frequency, and LH test patterns with native charts.

Medical Reports
Generate professional PDF reports with your cycle history, symptom data, and LH results — ready for your next doctor visit.

PRIVACY PROMISE:
✓ No account required
✓ No cloud storage
✓ No data sharing
✓ No network access
✓ No analytics or tracking

Your health data belongs to you — and stays with you.

DISCLAIMER: This app is a data recording tool only. It does not provide medical advice, diagnosis, or treatment recommendations. Always consult a qualified healthcare provider for medical decisions.
```

### 16.4 App Store Screenshots Required

| Device | Size | Count | Content |
|--------|------|-------|---------|
| iPhone 6.7" (iPhone 15 Pro Max) | 1290x2796 | 5–10 | Feature showcase |
| iPhone 6.5" (iPhone 11 Pro Max) | 1242x2688 | 5–10 | Feature showcase |

**Screenshot Sequence**:
1. Cycle tracking calendar with period markers
2. Symptom tracking screen with severity stars
3. LH test recording with photo thumbnails
4. Reports & analytics with trend charts
5. Medical report PDF preview with share sheet

### 16.5 Keywords (for App Store Search)

```
PCOS, period tracker, cycle tracker, symptom log, LH test, 
polycystic ovary, irregular periods, hormone tracking, 
medical report, private health, ovulation test, 
women's health, fertility log, endometriosis
```

### 16.6 Review Information

| Item | Value |
|------|-------|
| Review Notes | "This app stores all data locally using Core Data. No network requests are made. No account is required. Camera/photo permissions are only used for LH test strip photo capture." |
| Demo Account | Not applicable (no account system) |
| Contact Email | Required — provide developer email |
| Contact Phone | Optional |

### 16.7 Submission Final Checklist

- [ ] App builds without errors or warnings
- [ ] All unit tests pass
- [ ] All UI tests pass
- [ ] No memory leaks (verified with Instruments)
- [ ] App icon uploaded (1024x1024)
- [ ] Launch screen configured
- [ ] Privacy policy URL is accessible
- [ ] Support URL is accessible
- [ ] Medical disclaimer is visible in app
- [ ] App Store description is complete and accurate
- [ ] Screenshots captured for required device sizes
- [ ] Age rating confirmed (4+)
- [ ] Price set ($9.99)
- [ ] Availability set (United States)
- [ ] No third-party frameworks or SDKs
- [ ] Info.plist has all required keys
- [ ] PrivacyInfo.xcprivacy is included
- [ ] ITSAppUsesNonExemptEncryption = NO

---

## Appendix A: CycleOne Code Reference Map

This appendix maps CycleOne source files to their PCOS Cycle Tracker equivalents, guiding the adaptation process.

| CycleOne File | PCOS Cycle Tracker Equivalent | Action |
|--------------|-------------------------------|--------|
| `CycleOneApp.swift` | `PCOS_CycleApp.swift` | Adapt: change model container, tab structure |
| `PersistenceController.swift` | `PersistenceController.swift` | Adapt: add Symptom, LHTestResult entities |
| `CycleOne.xcdatamodeld` | `PCOS_Cycle.xcdatamodeld` | New: 3 entities instead of 1 |
| `ThemeManager.swift` | `ThemeManager.swift` | Reuse: add PCOS accent colors |
| `Color+Theme.swift` | `Color+Theme.swift` | Extend: teal/coral/lavender/ocean/sage |
| `Date+Extensions.swift` | `Date+Extensions.swift` | Reuse as-is |
| `View+Extensions.swift` | `View+Extensions.swift` | Reuse as-is |
| `CycleEngine.swift` | `CycleCalculator.swift` | Adapt: remove prediction, keep calculations |
| `CycleManager.swift` | (Merged into CycleViewModel) | Merge: combine with ViewModel |
| `ExportService.swift` | `PDFGenerator.swift` | Extend: add PDF medical report |
| `NotificationService.swift` | (Not in MVP) | Skip: no notifications in v1 |
| `CycleViewModel.swift` | `CycleViewModel.swift` | Adapt: remove prediction, add PCOS logic |
| `InsightsViewModel.swift` | `AnalyticsViewModel.swift` | Adapt: add symptom & LH analytics |
| `LogViewModel.swift` | (Split into SymptomVM + LHTestVM) | Split: separate concerns |
| `MainTabView.swift` | `MainTabView.swift` | Adapt: 5 tabs instead of 3 |
| `CalendarView.swift` | `CalendarGridView.swift` | Adapt: PCOS period markers |
| `CalendarDayCell.swift` | (Inline in CalendarGridView) | Merge: simplify for PCOS |
| `CalendarDayDetailView.swift` | `LogPeriodSheet.swift` | Adapt: period start/end logging |
| `CalendarLegendView.swift` | (Inline in CycleView) | Merge: simplify |
| `CycleHeaderView.swift` | (Inline in CycleView) | Merge: simplify |
| `InsightsView.swift` | `ReportsView.swift` | Adapt: add PDF generation |
| `CycleComparisonView.swift` | `CycleTrendChart.swift` | Adapt: cycle length trend |
| `CycleHistoryList.swift` | (Inline in CycleView) | Merge: simplify |
| `LogView.swift` | `AddSymptomSheet.swift` | Adapt: symptom logging form |
| `FlowPickerView.swift` | (Not needed) | Skip: PCOS uses different flow model |
| `SymptomGridView.swift` | `SymptomGridView.swift` | Adapt: PCOS-specific symptoms |
| `SettingsView.swift` | `SettingsView.swift` | Adapt: add data management |
| `AboutView.swift` | `AboutView.swift` | Reuse: add PCOS attribution |
| `EmptyStateView.swift` | `EmptyStateView.swift` | Reuse as-is |
| `OnboardingTipView.swift` | `OnboardingView.swift` | Adapt: PCOS-specific onboarding |
| `PhaseIndicator.swift` | (Not needed — no prediction) | Skip: no cycle phases in PCOS tracker |
| `PrivacyPolicyView.swift` | `PrivacyPolicyView.swift` | Reuse as-is |

---

## Appendix B: Error Handling Standards

All ViewModels must follow this error handling pattern:

```swift
@Observable
final class SomeViewModel {
    enum ErrorState {
        case none
        case loading
        case error(String)
    }
    
    var errorState: ErrorState = .none
    
    func handleError(_ error: Error, context: String) {
        errorState = .error("\(context): \(error.localizedDescription)")
    }
    
    func clearError() {
        errorState = .none
    }
}
```

**Rules**:
- Never show raw error messages to users — always provide user-friendly descriptions
- Never crash on data errors — always catch and display gracefully
- Core Data operations must use `do/catch` blocks
- Image operations must handle nil/empty data gracefully
- PDF generation must handle empty datasets without crashing

---

## Appendix C: Git Commit Message Format

All commits must follow this format:

```
type(scope): description

[optional body]
[optional footer]
```

**Types**:
- `feat`: New feature
- `fix`: Bug fix
- `refactor`: Code restructuring without behavior change
- `style`: UI/styling changes
- `docs`: Documentation changes
- `test`: Test additions or changes
- `chore`: Build, config, or tooling changes
- `clean`: Deprecated code removal (per Rule 3)

**Scopes**:
- `cycle`: Cycle tracking feature
- `symptom`: Symptom tracking feature
- `lh`: LH test recording feature
- `report`: Reports & analytics feature
- `settings`: Settings feature
- `onboarding`: Onboarding flow
- `core`: Core data, persistence, theming
- `shared`: Shared components

**Examples**:
```
feat(cycle): implement calendar grid with period markers
fix(symptom): correct severity slider range to 1-5
refactor(report): extract PDF generation into PDFGenerator service
clean(cycle): remove deprecated CycleEngine prediction methods
  - Replaced by CycleCalculator.calculateCycleLength()
  - Verified: no references remain
  - Cleanup scope: Services/CycleEngine.swift
test(lh): add image compression and storage tests
chore(core): configure Core Data model for PCOS entities
```

---

## Appendix D: Performance Benchmarks

| Operation | Target | Maximum Acceptable |
|-----------|--------|-------------------|
| App cold launch | < 1.5s | 2.0s |
| Tab switch | < 100ms | 200ms |
| Calendar month change | < 100ms | 200ms |
| Add cycle entry | < 200ms | 500ms |
| Add symptom entry | < 200ms | 500ms |
| Add LH test with photo | < 500ms | 1.0s |
| Chart rendering (50 points) | < 300ms | 500ms |
| Chart rendering (200 points) | < 500ms | 1.0s |
| PDF generation (20 entries) | < 2.0s | 3.0s |
| PDF generation (100 entries) | < 5.0s | 8.0s |
| Data export (JSON) | < 1.0s | 2.0s |
| Delete all data | < 500ms | 1.0s |

---

*End of PCOS Cycle Tracker — US Market Development Operation Guide*