<p align="center">
  <img src="assets/icon/calculator.png" alt="Calculator app icon" width="96" />
</p>

<h1 align="center">Calculator</h1>

<p align="center">
  A Flutter calculator that evaluates full expressions with brackets, keeps a history of results, and switches between light and dark themes.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/State-Provider-FF8A3D?style=flat-square" alt="Provider" />
  <img src="https://img.shields.io/badge/Status-Complete-0A0A0B?style=flat-square" alt="Status: complete" />
</p>

---

## Overview

My second Flutter app. Instead of calculating one operation at a time, it reads the whole expression you type (for example `(12+8)x3/4`) and solves it with the **Shunting Yard algorithm**, so operator precedence and brackets work the way you expect.

## Features

- **Expression evaluation**: `+`, `-`, `x`, `/`, decimals and nested brackets, solved with correct operator precedence.
- **Live input and result fields**: the expression and its answer are shown together, and long numbers shrink to fit (`auto_size_text`).
- **History**: every result is saved for the session, with a dedicated History tab and a "Delete All" option.
- **Light and dark themes**: toggled from the drawer and shared across the app with `provider`.
- **Navigation drawer**: jump between Calculator and History, or send me an email.
- **Branded launch**: custom launcher icon and native splash screen.

## Tech stack

| Layer | Technology |
| :--- | :--- |
| Framework | Flutter (Dart SDK `^3.8.1`) |
| State management | `provider` (theme), `setState` (calculator) |
| UI | `velocity_x`, `google_fonts` (Lato), `auto_size_text` |
| Branding | `flutter_launcher_icons`, `flutter_native_splash` |

## Project structure

```text
lib/
├── backend/     # Expression parsing (Shunting Yard), display buffer, history
├── buttons/     # Keypad layout and button actions
├── pages/       # Calculator and History screens
├── utils/       # Routes, light/dark themes, theme notifier
└── widgets/     # Drawer, input/result fields, history list, button widget
```

## Run it locally

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.32 or later) and an emulator or a connected device.

```bash
git clone https://github.com/MrHaseebKhalid/calculator_app.git
cd calculator_app
flutter pub get
flutter run
```

## Status

Complete. Built in 2025 while learning Flutter, and kept here as part of my learning path. History lives in memory, so it resets when the app closes.

## Author

**Haseeb Khalid** · [mrhaseebkhalid.com](https://mrhaseebkhalid.com) · [GitHub](https://github.com/MrHaseebKhalid) · [LinkedIn](https://linkedin.com/in/mrhaseebkhalid)
