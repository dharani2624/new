# Urbania — Municipality Guide

**Project Title:** Municipality Guide  
**Application Name:** Urbania  
**Domain:** Government Services  
**Platform:** Android Mobile Application (Flutter)  
**Project ID:** `URBANIA-MG-2026`  
**Version:** `1.0.0+1`

---

## 1. Description
**Urbania** is a clean, user-friendly Android mobile application built with Flutter that serves as a single-stop municipality guide for citizens. It brings together essential municipal service information, step-by-step procedural guides, interactive document checklists, categorized FAQs, public notifications, a civic awareness quiz, bookmarks, grievance reporting, and citizen account management backed by local SQLite persistence.

## 2. Objectives
- Simplify access to common municipality services and procedures for everyday citizens.
- Provide clear, structured eligibility details, required documents, and official government reference links.
- Help residents track preparation progress using persistent document checklists.
- Increase civic awareness through a multi-level quiz with explanations and attempt history.
- Offer a consistent, accessible, and responsive government-service UI across Android phone and tablet sizes.

## 3. Features & Working Functionalities
| Feature | Description |
| :--- | :--- |
| **Splash Screen** | Animated navy-to-blue civic splash screen with Urbania branding and automatic navigation. |
| **Home Screen** | Welcome banner, live search bar, quick-access shortcuts, service categories, important announcements, and frequently used services. |
| **Navigation System** | 5-tab Material 3 bottom navigation bar (**Home**, **Services**, **Guide**, **Quiz**, **Profile**) plus a side drawer for secondary pages. |
| **User Registration & Login** | Email/password authentication with salted password hashing, validation, show/hide password toggle, forgot-password reset dialog, and secure logout. |
| **User Dashboard** | Municipality overview banner, quick stats, responsive available facilities grid, important updates, and recently accessed services. |
| **Municipality Service Categories** | Clickable cards for **Birth Certificate**, **Death Certificate**, **Property Tax**, **Water Supply**, **Sanitation**, **Building Permission**, and **Trade Licence**. |
| **Service Information** | Full descriptions, eligibility, required documents, numbered steps, official reference portal links (`crsorgi.gov.in`, `services.india.gov.in`, `india.gov.in`), and verification disclaimer. |
| **Step-by-Step Guide** | Expandable numbered instructions with practical examples for all 7 procedures. |
| **Document Checklist** | Persistent checkboxes, live completion progress bar, pending count, and reset option per service. |
| **Unified Search** | Live search across services, documents, guides, and FAQs with filter chips and empty-state feedback. |
| **Quiz Module & Results** | **Easy**, **Medium**, and **Difficult** levels with answer validation, explanations, score/correct/incorrect summary, retry, and persistent attempt history. |
| **FAQ Section** | Categorized expandable FAQs covering **Certificates**, **Property Tax**, **Water Supply**, and **Sanitation**. |
| **Notifications** | Notification history with unread count, **Mark all read**, **All / Unread / Read** filters, and persistent read/unread status. |
| **Bookmarks** | Permanent bookmarking and removal of favourite services and guides. |
| **User Profile** | Displays name, email, and mobile number with validated **Update Details** dialog and logout confirmation. |
| **Help & Support** | Emergency contact info (`112`, `101`), desk hours, FAQ link, and validated feedback form with confirmation dialog. |

## 4. Target Users
- Residents and homeowners navigating municipal taxes, utilities, and certificates.
- First-time applicants looking for clear step-by-step civic procedures and document checklists.
- Small business owners checking trade licence and building permission guidance.
- Students and citizens learning about municipal governance through the civic quiz.

## 5. Technologies Used
- **Framework:** Flutter (Dart SDK `>=3.3.0 <4.0.0`)
- **UI Design:** Material Design 3 with custom civic color palette (`#0F3460`, `#1A5F9E`, `#0D9488`)
- **Local Database:** SQLite (`sqflite: ^2.3.3+1`, `path: ^1.9.0`)
- **Preferences Storage:** `shared_preferences: ^2.3.2` (checklist & notification read states)
- **External Links:** `url_launcher: ^6.3.0`
- **State / Utilities:** `provider: ^6.1.2`, `intl: ^0.19.0`, `cupertino_icons: ^1.0.8`
- **Linting & Testing:** `flutter_lints: ^4.0.0`, `flutter_test`

## 6. Technical Flow
```text
SplashScreen (auto-navigate)
   └── HomeScreen (Bottom NavigationBar + Drawer)
         ├── Home       ── Quick Access / Search / Notices / Categories
         ├── Services   ── ServiceDetailScreen ── Checklist / Official Link / Bookmark
         ├── Guide      ── Expandable Step-by-Step Procedures
         ├── Quiz       ── Level Picker ── Questions ── Results & SQLite History
         └── Profile    ── Edit Details / Login / Register / Logout
               └── Drawer / Links ── Dashboard, Checklist, Search, FAQs,
                                     Bookmarks, Notices, Contacts, Help & Support
```

## 7. Architecture & Folder Structure
```text
Source-Code/
├── android/                  # Android platform config (com.urbania.app)
├── assets/                   # Image and icon asset directories
├── lib/
│   ├── app/
│   │   ├── constants/        # AppConstants (name, tagline, domain, version)
│   │   ├── routes/           # Centralized AppRoutes named routing
│   │   └── theme/            # Material 3 AppTheme palette, typography & inputs
│   ├── core/
│   │   ├── data/             # SampleData (7 services, notices, contacts)
│   │   ├── database/         # AppDatabase singleton (SQLite schema & CRUD)
│   │   ├── models/           # Core domain models
│   │   └── services/         # AuthService, BookmarkService, QuizResultService,
│   │                         # ChecklistService, NotificationService
│   ├── features/             # Feature-first modules:
│   │   ├── auth/             # Login & Registration screens
│   │   ├── bookmarks/        # Saved bookmarks screen
│   │   ├── checklist/        # Document checklist screen
│   │   ├── complaints/       # Grievance submission screen
│   │   ├── contacts/         # Helplines & emergency contacts screen
│   │   ├── dashboard/        # User dashboard screen
│   │   ├── faq/              # Categorized FAQ screen
│   │   ├── guide/            # Step-by-step guide screen
│   │   ├── help/             # Help & support + feedback screen
│   │   ├── home/             # Home dashboard, bottom nav & drawer
│   │   ├── notices/          # Notification center & read/unread history
│   │   ├── profile/          # Citizen profile & edit dialog
│   │   ├── quiz/             # Multi-level quiz & results history
│   │   ├── search/           # Unified search screen
│   │   ├── services/         # Services list & ServiceDetailScreen
│   │   └── splash/           # Animated splash screen
│   ├── shared/widgets/       # Reusable UI cards, headers, stat tiles
│   └── main.dart             # App entry point
├── test/
│   └── widget_test.dart      # Automated widget tests
├── analysis_options.yaml     # Lint rules
└── pubspec.yaml              # Project metadata & dependencies
```

## 8. Database Details (SQLite — `urbania.db`)
Managed by `lib/core/database/app_database.dart` with full CRUD support:
- **`users`** — `id`, `full_name`, `email` (UNIQUE), `mobile_number`, `password_hash`, `is_logged_in`
- **`bookmarks`** — `id`, `type` (`service` / `guide`), `item_key`, `created_at` (UNIQUE pair)
- **`quiz_results`** — `id`, `difficulty`, `score`, `total`, `incorrect`, `date_iso`

`shared_preferences` stores lightweight UI flags:
- Document checklist completion indices per service (`urbania_checklist_<id>`)
- Notification read/unread IDs (`urbania_read_notifications`)

## 9. Installation & Execution Steps
```bash
# 1. Navigate to the Flutter project directory
cd Source-Code

# 2. Fetch dependencies
flutter pub get

# 3. Run static analysis and tests
flutter analyze
flutter test

# 4. Run on a connected Android device or emulator
flutter run

# 5. Build a release APK
flutter build apk --release
```

## 10. Screenshots
Screenshots can be placed inside the repository’s `assets/screenshots/` directory (e.g., Splash, Home, Services, Service Details, Document Checklist, Quiz Results, Profile).

## 11. Future Enhancements
- Cloud backend sync (e.g., live municipal API integration) for real-time notices and grievance tracking.
- Multi-language support for regional accessibility.
- Push notifications for urgent civic alerts and tax deadlines.
- Dark mode theme toggle and GPS-based ward office locator.

## 12. Conclusion
**Urbania** delivers a cohesive, responsive, and well-structured Android municipality guide combining essential civic information, practical preparation tools, interactive learning, and persistent local SQLite storage in a clean Material 3 interface.
