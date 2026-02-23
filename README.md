# VehicleVault

An automotive inventory management demo built with Flutter and Dart. Vehicles are automatically sorted by a **sell-priority algorithm** that factors in days on lot and demo status — surfacing the units that need to move most urgently.

Built as an interview demo for Cox Automotive.

---

## Screenshots of the UI

<img width="1509" height="808" alt="image" src="https://github.com/user-attachments/assets/1c683411-29fb-4d1e-b4ee-137b318982e4" />


## Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) **3.10+** (Dart ≥ 3.0)
- Verify your setup: `flutter doctor`

---

## Getting Started

### 1. Scaffold a new Flutter project

```bash
flutter create vehicle_vault
cd vehicle_vault
```

### 2. Replace the generated files with this project's source

Copy the following into the `vehicle_vault/` directory you just created:

```
pubspec.yaml        ← replaces the generated one
lib/                ← replaces the generated lib/ folder entirely
```

Your final structure should look like:

```
vehicle_vault/
├── pubspec.yaml
└── lib/
    ├── main.dart
    ├── models/
    │   └── vehicle.dart
    ├── utils/
    │   └── priority_algorithm.dart
    ├── providers/
    │   └── vehicle_provider.dart
    ├── widgets/
    │   └── vehicle_card.dart
    └── screens/
        ├── inventory_screen.dart
        └── vehicle_detail_screen.dart
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Run the app

```bash
# Default device (Chrome, simulator, or connected phone)
flutter run

# Specific target
flutter run -d chrome          # Web
flutter run -d ios             # iOS Simulator
flutter run -d android         # Android Emulator
```

---

## Architecture

| Layer | File | Responsibility |
|---|---|---|
| Model | `models/vehicle.dart` | Immutable data; derived `daysOnLot` |
| Business logic | `utils/priority_algorithm.dart` | Score calculation — pure Dart, zero Flutter deps |
| State | `providers/vehicle_provider.dart` | ChangeNotifier; sorting, filtering |
| UI – Screen | `screens/inventory_screen.dart` | List view + search bar |
| UI – Screen | `screens/vehicle_detail_screen.dart` | Detail view + score breakdown |
| UI – Widget | `widgets/vehicle_card.dart` | Reusable card with urgency accent |

State management uses **Provider** (`ChangeNotifierProvider`) placed at the app root in `main.dart`.

---

## The Priority Algorithm

```
Priority Score = daysOnLot + (isDemo ? 15 : 0)
```

| Score | Urgency | Accent color |
|---|---|---|
| 0 – 13 | Normal | Green |
| 14 – 29 | Warning | Amber |
| 30 + | Critical | Red |

The 15-day **demo penalty** treats demo units as if they arrived 15 days earlier than their actual timestamp. This accounts for wear and depreciation that aren't fully captured by the odometer reading alone.

All threshold constants live exclusively in `VehiclePriorityAlgorithm` — no magic numbers scattered across the UI.

---

## Dependencies

| Package | Version | Purpose |
|---|---|---|
| `provider` | ^6.1.2 | State management |
| `intl` | ^0.19.0 | Currency, mileage, and date formatting |
