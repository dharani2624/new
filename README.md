# Urbania — Municipality Guide

**Application Name:** Urbania  
**Project Title:** Municipality Guide  
**Project ID:** `URBANIA-MG-2026`  
**Domain:** Government Services  
**Platform:** Android Mobile Application (Flutter)  
**Version:** `1.0.0+1`

---

## Project Description
**Urbania** is a clean, user-friendly Android mobile application built with Flutter that serves as a single-stop municipality guide for citizens. It brings together essential municipal service information, step-by-step procedural guides, interactive document checklists, categorized FAQs, public notifications, a civic awareness quiz, bookmarks, grievance reporting, and citizen account management backed by local SQLite persistence.

## Project Objectives
- Simplify access to common municipality services and procedures for everyday citizens.
- Provide clear, structured eligibility details, required documents, and official government reference links.
- Help residents track preparation progress using persistent document checklists.
- Increase civic awareness through a multi-level quiz with explanations and attempt history.
- Offer a consistent, accessible, and responsive government-service UI across Android phone and tablet sizes.

## Application Features & Working Functionalities
| Feature | Working Functionality |
| :--- | :--- |
| **Splash Screen** | Animated navy-to-blue civic splash screen with Urbania branding and automatic navigation. |
| **Home Screen** | Welcome banner, live search bar, quick-access shortcuts, service categories, important announcements, and frequently used services. |
| **Navigation System** | 5-tab Material 3 bottom navigation bar (**Home**, **Services**, **Guide**, **Quiz**, **Profile**) plus a side drawer for secondary pages. |
| **User Registration & Login** | Email/password authentication with salted password hashing, validation, show/hide password toggle, forgot-password reset dialog, and secure logout. |
| **User Dashboard** | Municipality overview banner, quick stats, responsive available facilities grid (`2` columns on phones, `4` on tablets), important updates, and recently accessed services. |
| **Municipality Service Categories** | Clickable cards for **Birth Certificate**, **Death Certificate**, **Property Tax**, **Water Supply**, **Sanitation**, **Building Permission**, and **Trade Licence**. |
| **Service Information** | Descriptions, eligibility, required documents, numbered steps, official reference portal links (`crsorgi.gov.in`, `services.india.gov.in`, `india.gov.in`), and verification disclaimer. |
| **Step-by-Step Guide** | Expandable numbered instructions with practical examples for all 7 procedures. |
| **Document Checklist** | Persistent checkboxes, live completion progress bar, pending count, and reset option per service. |
| **Unified Search** | Live search across services, documents, guides, and FAQs with filter chips and empty-state feedback. |
| **Quiz Module & Results** | **Easy**, **Medium**, and **Difficult** levels with answer validation, explanations, total score/correct/incorrect summary, retry, and persistent attempt history. |
| **FAQ Section** | Categorized expandable FAQs covering **Certificates**, **Property Tax**, **Water Supply**, and **Sanitation**. |
| **Notifications** | Notification history with unread count, **Mark all read**, **All / Unread / Read** filters, and persistent read/unread status. |
| **Bookmarks** | Permanent bookmarking and removal of favourite services and guides. |
| **User Profile** | Displays name, email, and mobile number with validated **Update Details** dialog and logout confirmation. |
| **Help & Support** | Emergency contact info (`112`, `101`), desk hours, FAQ link, and validated feedback form with confirmation dialog. |

## Target End Users
- Residents and homeowners navigating municipal taxes, utilities, and certificates.
- First-time applicants looking for clear step-by-step civic procedures and document checklists.
- Small business owners checking trade licence and building permission guidance.
- Students and citizens learning about municipal governance through the civic quiz.

## Technologies Used
- **Framework:** Flutter (Dart SDK `>=3.3.0 <4.0.0`)
- **UI Design:** Material Design 3 with custom civic palette (`#0F3460`, `#1A5F9E`, `#0D9488`)
- **Local Database:** SQLite (`sqflite: ^2.3.3+1`, `path: ^1.9.0`)
- **Preferences Storage:** `shared_preferences: ^2.3.2` (document checklists & notification read states)
- **External Links:** `url_launcher: ^6.3.0`
- **State & Utilities:** `provider: ^6.1.2`, `intl: ^0.19.0`, `cupertino_icons: ^1.0.8`
- **Linting & Testing:** `flutter_lints: ^4.0.0`, `flutter_test`

## Technical Flow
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

## Database Details (SQLite — `urbania.db`)
Managed by `Source-Code/lib/core/database/app_database.dart` with full CRUD support:
- **`users`** — `id`, `full_name`, `email` (UNIQUE), `mobile_number`, `password_hash`, `is_logged_in`
- **`bookmarks`** — `id`, `type` (`service` / `guide`), `item_key`, `created_at` (UNIQUE pair)
- **`quiz_results`** — `id`, `difficulty`, `score`, `total`, `incorrect`, `date_iso`

## Execution Steps
```bash
# 1. Navigate to the Flutter project directory
cd Source-Code

# 2. Install dependencies
flutter pub get

# 3. Run static analysis and widget tests
flutter analyze
flutter test

# 4. Run on a connected Android device or emulator
flutter run

# 5. Build a release APK
flutter build apk --release
```

## Repository Structure
- `Source-Code/` — Complete Flutter Android application source, tests, and config
- `assets/screenshots/` — Application screenshots directory
- `apk/` — Compiled APK builds
- `setup/` — Project template setup and tooling
