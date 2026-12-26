# Urbania — Municipality Guide

**Domain:** Government Services  
**Platform:** Android Mobile Application (Flutter)  
**Application Name:** Urbania

## Overview
Urbania is a civic municipality guide app designed to help citizens access municipal services, public notices, ward details, emergency/helpline contacts, and grievance reporting in one place.

## Project Structure
```
Source-Code/
├── android/                  # Android platform configuration
├── assets/                   # Images and icon assets
├── lib/
│   ├── app/
│   │   ├── constants/        # App-wide constants and strings
│   │   ├── routes/           # Named routes and navigation config
│   │   └── theme/            # Material 3 civic color palette & typography
│   ├── core/
│   │   └── models/           # Core domain models (MunicipalityService, etc.)
│   ├── features/
│   │   ├── home/             # Home dashboard module
│   │   ├── services/         # Municipal services directory
│   │   ├── complaints/       # Grievance / complaint submission
│   │   ├── notices/          # Public announcements & notices
│   │   └── contacts/         # Ward & emergency helpline directory
│   ├── shared/
│   │   └── widgets/          # Reusable UI components
│   └── main.dart             # Application entry point
├── test/
│   └── widget_test.dart      # Basic smoke test
├── analysis_options.yaml     # Dart & Flutter lint rules
└── pubspec.yaml              # Project metadata and dependencies
```

## Getting Started
```bash
flutter pub get
flutter run
```
