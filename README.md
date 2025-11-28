# Tripbff Canary Matching Demo

A dark, animated Flutter demo that simulates a “Meet other canaries” feature for language learners. The experience highlights GetX-powered state management, fake network APIs, and playful match badges inspired by Tripbff vibes.

## Stack
- Flutter (stable channel)
- GetX for routing and controllers
- `cached_network_image` for remote avatars
- `google_fonts` for Poppins typography
- `flutter_animate` for subtle motion cues

## Getting Started
```bash
flutter pub get
flutter run
```

## Architecture

The feature lives under `lib/features/meet_canaries/` with a simple, test-friendly split:
- `data/` – `CanaryUser` model, fake API, and repository supplying deterministic demo data plus the current user profile.
- `controllers/` – GetX controllers for fetching users, computing mirror/twin priorities, and driving the matching flow.
- `views/` – `MeetCanariesScreen` (horizontal suggestions + vertical list) and `ProfileScreen` (detail view).
- `widgets/` – Reusable cards, badges, and the animated matching bottom sheet.

The app entry point (`lib/main.dart`) wires everything through a `GetMaterialApp`, dark theme, and initial bindings.

## Matching Logic

Let `U` be the current user and `C` a candidate canary. Languages are stored as lists of strings (`English`, `French`, `Spanish`).

- **Mirror Canary** ⇢ `(U.speaks ∩ C.learns) ≠ ∅` **and** `(U.learns ∩ C.speaks) ≠ ∅`
- **Twin Canary** ⇢ `(U.speaks ∩ C.speaks) ≠ ∅` **and** `(U.learns ∩ C.learns) ≠ ∅`
- Priority order: both → mirror → twin → everyone else.

The fake API introduces a short delay (700 ms for listing, 1 s for matching) to mimic real calls, and the UI surfaces retry affordances if loading fails.
