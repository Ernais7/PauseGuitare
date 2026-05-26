# 🎸 Pause Guitare

A Flutter mobile application for the **Pause Guitare** music festival. Browse the artist lineup, manage your favorites, and stay up to date with the festival programme.

---

## 📱 Features

- **Home screen** — Festival overview with a countdown and artist carousel
- **Programme screen** — Full festival schedule with a search filter by artist name
- **User screen** — Personal space with two tabs:
  - **Favorites** — View and manage your saved programme slots
  - **Notifications** — Quick access to your device notification settings

---

## 🛠 Tech Stack

| Technology | Usage |
|---|---|
| [Flutter](https://flutter.dev/) | Mobile framework |
| [Dart](https://dart.dev/) | Programming language |
| [go_router](https://pub.dev/packages/go_router) | Navigation & routing |
| [provider](https://pub.dev/packages/provider) | State management |
| [shared_preferences](https://pub.dev/packages/shared_preferences) | Local favorites storage |
| [http](https://pub.dev/packages/http) | API calls |
| [intl](https://pub.dev/packages/intl) | Date formatting (fr_FR) |
| [flutter_svg](https://pub.dev/packages/flutter_svg) | SVG assets rendering |
| [app_settings](https://pub.dev/packages/app_settings) | Open device settings |
| [json-server](https://github.com/typicode/json-server) | Local REST API (dev only) |

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- [Node.js](https://nodejs.org/) (for the local API)
- An Android emulator or physical device

### Installation

1. Clone the repository:
```bash
git clone https://github.com/Ernais7/PauseGuitare.git
cd pauseguitare
```

2. Install Flutter dependencies:
```bash
flutter pub get
```

3. Install and start the local API:
```bash
npm install -g json-server
json-server db.json
```

4. Run the app:
```bash
flutter run
```

> The local API runs on `http://localhost:3000`. On the Android emulator, it is accessible at `http://10.0.2.2:3000`.

---

## 📁 Project Structure

```
lib/
├── models/           # Data models (Artist, Programme, ...)
├── pages/            # Page-level widgets
├── providers/        # State management (BottomNavbarProvider)
├── screens/          # Screen scaffolds
├── services/         # API calls & router
├── theme/            # Colors & theme
└── widgets/
    ├── home/         # Home screen widgets
    ├── programme/    # Programme screen widgets
    ├── shared/       # Shared widgets (Navbar, BottomNavbar, ...)
    └── user/         # User screen widgets (favorites, notifications)
```

---

## 📄 License

This project was made as part of a school evaluation. All rights reserved.
