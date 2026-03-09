# Response Dashboard

A responsive Flutter finance dashboard for tracking income, expenses, transactions, and quick invoicing. The app adapts its layout for mobile, tablet, and desktop with a clean, professional UI.

---

## Project Overview

**Response Dashboard** is a cross-platform financial dashboard that provides:

- **All Expenses** — Categorized expense overview with selectable items (e.g. Design, Entertainment)
- **Quick Invoice** — Form to create invoices with latest transaction list
- **My Card** — Card display with card number and user info (swipeable on smaller screens)
- **Transaction History** — List of recent transactions (withdrawal/deposit)
- **Income Section** — Interactive pie chart (via `fl_chart`) and income breakdown by category

The app uses **adaptive layouts** with breakpoints at 800px (tablet) and 1250px (desktop). On mobile, the drawer is hidden behind a menu icon; on tablet and desktop, the sidebar is always visible.

---

## Features

- **Responsive layout** — Mobile, tablet, and desktop layouts with `LayoutBuilder` and `SizeConfig`
- **Sidebar drawer** — User info, navigation items, settings/logout (collapsible on mobile)
- **All Expenses** — Expense categories with active/inactive states and monthly selector
- **Quick Invoice** — Latest transactions and invoice form (title, amount fields, buttons)
- **My Card** — Card UI with `expandable_page_view` for multiple cards and dot indicator
- **Transaction History** — Scrollable transaction list with date, title, amount, and type
- **Income chart** — Touchable pie chart and income details list
- **Responsive typography** — `AppStyles` with scale factor for different screen sizes
- **Custom assets** — SVG assets via `flutter_svg` and generated `app_images.dart`
- **Device Preview** — Optional `device_preview` wrapper for multi-device UI testing

---

## Tech Stack

| Category        | Technology / Package                          |
|----------------|-----------------------------------------------|
| **Framework**   | Flutter (SDK ^3.9.2)                          |
| **State**       | Flutter built-in (`StatefulWidget` / `setState`) |
| **Charts**      | [fl_chart](https://pub.dev/packages/fl_chart) ^1.1.1 |
| **SVG**         | [flutter_svg](https://pub.dev/packages/flutter_svg) ^2.2.3 |
| **Layout**      | [expandable_page_view](https://pub.dev/packages/expandable_page_view) ^1.2.1 |
| **Dev / Preview** | [device_preview](https://pub.dev/packages/device_preview) ^1.3.1 |
| **Icons**       | cupertino_icons ^1.0.8                         |
| **Linting**     | flutter_lints ^5.0.0                          |
| **Font**        | Montserrat (custom asset)                      |

No external state management (e.g. Provider, Bloc, Riverpod) is used; local UI state is handled with `StatefulWidget` and `setState`.

---

## Folder Structure

```
response_dashboard/
├── lib/
│   ├── main.dart                    # App entry, DevicePreview, MaterialApp → DashboardView
│   ├── core/
│   │   └── utils/
│   │       ├── app_style.dart       # Typography (AppStyles) and responsive font size
│   │       ├── app_images.dart      # Generated asset paths (from flutter_assets)
│   │       └── size_config.dart     # Breakpoints (tablet: 800, desktop: 1200) and init
│   ├── features/
│   │   └── home/
│   │       ├── model/               # Data models (no business logic)
│   │       │   ├── transaction_model.dart
│   │       │   ├── icome_details_model.dart
│   │       │   ├── user_info_model.dart
│   │       │   ├── drawer_item_model.dart
│   │       │   └── all_expenses_item_model.dart
│   │       └── presentation/
│   │           └── views/
│   │               ├── dashboard_view.dart           # Scaffold, drawer, AdaptiveLayout
│   │               └── widgets/
│   │                   ├── adaptive_layout_widget.dart   # Mobile / tablet / desktop switch
│   │                   ├── dashboard_*_layout_widget.dart # Per-breakpoint layouts
│   │                   ├── custom_drawer.dart
│   │                   ├── all_expenses.dart (+ header, item list, items)
│   │                   ├── quick_invoice.dart (+ form, header, latest_transaction)
│   │                   ├── my_card*.dart, my_card_and_transaction_history_section.dart
│   │                   ├── transaction_history.dart (+ item list, item)
│   │                   ├── income_section.dart (+ header, body, chart, details)
│   │                   ├── custom_background.dart, custom_button*.dart, custom_*.dart
│   │                   └── ... (drawer items, text fields, dots indicator, etc.)
│   └── generated/                   # Generated code (e.g. assets.dart)
├── assets/
│   └── images/                      # SVGs and images (e.g. Mask_group.png, gallery.svg)
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── README.md
```

- **`core/utils`** — App-wide styling, breakpoints, and asset constants.
- **`features/home/model`** — Simple data classes for transactions, income details, drawer items, etc.
- **`features/home/presentation/views`** — Single main view (`DashboardView`) and all UI built from reusable widgets in `widgets/`.

---

## Setup & Installation

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (compatible with SDK ^3.9.2)
- A code editor (e.g. VS Code or Android Studio) with the Flutter plugin

### Steps

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd response_dashboard
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Ensure assets and fonts**
   - `pubspec.yaml` already declares `assets/images/` and `assets/images/Mask_group.png`, `assets/images/gallery.svg`.
   - Font: `assets/fonts/Montserrat-Regular.ttf` (family: `Montserrat`).
   - If you use `flutter_assets`, ensure the codegen has been run so `lib/core/utils/app_images.dart` (or the configured output) is generated.

4. **Optional: Enable Device Preview**
   In `lib/main.dart`, set `DevicePreview(enabled: true, ...)` to preview the app in multiple device frames.

---

## How to Run the Project

- **Default device (e.g. Chrome or connected device):**
  ```bash
  flutter run
  ```

- **Specific platform:**
  ```bash
  flutter run -d chrome
  flutter run -d windows
  flutter run -d android
  flutter run -d ios
  ```

- **Release build:**
  ```bash
  flutter build web
  flutter build windows
  flutter build apk
  ```

---

## Screenshots

| Mobile | Tablet | Desktop |
|--------|--------|---------|
| *(Add screenshot of mobile layout)* | *(Add screenshot of tablet layout)* | *(Add screenshot of desktop layout)* |

*Place screenshots in the repo (e.g. `/docs` or `/screenshots`) and link them here.*

---

## Future Improvements

- **State management** — Introduce Provider, Riverpod, or Bloc for shared state (e.g. transactions, income data) and clearer separation of UI and logic.
- **Data layer** — Add repository/service layer and local or remote data source for transactions and income.
- **Authentication** — Replace placeholder user/drawer with real login and user profile.
- **Theming** — Support light/dark theme and make colors and typography configurable.
- **Tests** — Expand unit and widget tests for critical widgets and business logic.
- **Accessibility** — Improve semantics and screen reader support for chart and lists.
- **i18n** — Add localization for multi-language support.
- **Error handling** — Add user-facing error states and retry for any future API or storage calls.

---

## License

This project is private (`publish_to: 'none'` in `pubspec.yaml`). Adjust licensing as needed for your use.
