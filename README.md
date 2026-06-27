# Rick & Morty Character Browser 🛸

A Flutter app for browsing Rick and Morty characters, built with **BLoC/Cubit** state management and **Dio** for networking.

## Features

- 👾 Browse all characters in a 2-column grid
- 🔍 Search characters by name (local filtering — no extra API calls)
- 📺 View character details: status, species, gender, origin, location, and episodes
- 🎬 Tap episode badges to navigate to episode details (name, air date, character count)
- 📶 Offline detection — full-screen overlay with a retry button when there's no internet
- ⚠️ API error handling with a message and retry button
- 🎨 Hero transition from grid to detail screen
- ✨ Custom slide + fade animation on the search bar

## Screenshots

![App Demo](assets/images/demo.gif)

## Tech Stack

| Category | Technology |
|---|---|
| Language | Dart 3.8+ |
| Framework | Flutter |
| State Management | flutter_bloc 9.1.1 |
| Networking | dio 5.9.0 |
| Connectivity | flutter_offline 5.0.0 |
| Animations | AnimatedSwitcher, Hero, custom transitions |

## Architecture

This project uses a **simplified layered architecture** — intentionally skipping Clean Architecture's domain layer, since the app scope doesn't justify the extra abstraction.

**data/** — models, repository, and web services (Dio HTTP client).

**business_logic/** — Cubits manage characters and episodes state independently.

**presentation/** — screens and reusable widgets.

**core/** — app-wide constants (colors, strings, API base URL).

**app_router.dart** — handles routing and dependency wiring; cubits and repository are instantiated once here and shared via `BlocProvider.value`.

## Folder Structure

```
lib/
├── main.dart
├── app_router.dart
├── business_logic/
│   └── cubit/
│       ├── characters_cubit.dart
│       ├── characters_state.dart
│       ├── episodes_cubit.dart
│       └── episodes_state.dart
├── core/
│   └── constants/
│       ├── app_colors.dart
│       └── app_strings.dart
├── data/
│   ├── models/
│   │   ├── characters.dart
│   │   └── episode.dart
│   ├── repository/
│   │   └── characters_repository.dart
│   └── web_services/
│       └── characters_web_services.dart
└── presentation/
    ├── screens/
    │   ├── characters_screen.dart
    │   ├── character_details_screen.dart
    │   └── episode_details_screen.dart
    └── widgets/
        ├── character_item.dart
        └── build_search_field.dart
```

## API

Uses the [Rick and Morty API](https://rickandmortyapi.com) — free, public, no authentication required.

| Method | Endpoint | Description |
|---|---|---|
| GET | `/character` | Fetch paginated list of all characters |
| GET | `/episode/{id}` | Fetch a single episode by ID |

Base URL: `https://rickandmortyapi.com/api/`

## Getting Started

```bash
git clone https://github.com/YOUR_USERNAME/rick-and-morty.git
cd rick-and-morty
flutter pub get
flutter run
```

No special setup needed. Make sure your device or emulator has an active internet connection.

## Key Design Decisions

- **Errors propagate up**: The web services layer doesn't catch errors — they bubble up to the Cubit, which catches them and emits an error state. The UI then shows a retry button.
- **Local search**: Characters are filtered from the already-loaded list in memory — no additional API calls on every keystroke.
- **Offline overlay**: `flutter_offline` wraps the characters screen and replaces the entire content with a "No Internet" screen when disconnected.
- **No domain layer**: Skipped intentionally — for an app this size, adding use cases and entities would be over-engineering.
