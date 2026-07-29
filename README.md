# 🛡️ IFSO Gate Pass — Flutter Edition

A digital visitor management app built with **Flutter**, developed as the final project for the Excelerate Mobile App Development with Flutter internship. It reimagines a real visitor gate-pass workflow (originally built for IFSO Special Cell, Ministry of Home Affairs, in React Native) as a native Flutter app.

## 📱 Overview

Security guards at a facility currently log visitor entries on paper. This app digitizes that process — a guard logs in, sees a dashboard of visitor activity, browses and filters visitor requests, checks full visit details, and approves or rejects entries. New visitors can be registered on the spot through a validated form.

## ✨ Features

- 🔐 Login screen with form validation and simulated authentication
- 🏠 Home dashboard with live stats (total / pending / approved visitors)
- 📋 Visitor Requests listing with status filters (All / Pending / Approved / Rejected) and pull-to-refresh
- 🔍 Visitor Details screen with full visit info and approve/reject actions
- 📝 New Visitor Entry form with field validation and department selection
- 🎨 Consistent branding — shared color palette, typography, and component theme across every screen

## 🛠️ Tech Stack

- **Flutter** (Dart) — UI framework
- **Provider** — state management
- **intl** — date formatting

## 🏗️ Architecture

```
lib/
  main.dart              # App entry point, providers, theme
  theme/                 # Centralized branding (colors, text styles, component themes)
  models/                # Visitor data model
  services/               # AuthService, VisitorService — app state + data layer
  screens/                # Login, Home, Visitor List, Visitor Detail, Visitor Form
  widgets/                # Reusable VisitorCard, StatusBadge
```

Data currently comes from an in-memory mock dataset inside `VisitorService`, with simulated network delays so the UI (loading states, pull-to-refresh) behaves like it would against a real API. The service is written so swapping the mock logic for real HTTP calls (e.g. to the existing IFSO Node.js backend) is a small, contained change — the rest of the app doesn't need to know the difference.

## ⚙️ Setup Instructions

1. Install [Flutter](https://docs.flutter.dev/get-started/install) (stable channel).
2. Clone this repository:
   ```bash
   git clone <this-repo-url>
   cd ifso-gatepass-flutter
   ```
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Run the app:
   ```bash
   flutter run
   ```
5. Login screen accepts any username with a password of 4+ characters (demo auth).

## 📸 Screenshots

_Add screenshots here after running the app — Login, Home, Visitor List, Visitor Details, and the New Entry form._

## 📝 Changelog

- **v1.0.0** — Initial release: Login, Home dashboard, Visitor Listing with filters, Visitor Details with approve/reject, New Visitor Entry form. Consistent theming applied across all screens.

## 🎯 Purpose

Built to demonstrate end-to-end Flutter app development — screen navigation, state management, form handling, and a consistent design system — as a portfolio-ready project for internship and job applications.
