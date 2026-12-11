# Registration App

A two-screen Flutter and Dart app. The first screen is a registration form
(name, age, gender and an optional email) with validation. Submitting the form
opens a second screen that shows the entered details; the back button returns
to the form.

## Project structure

- `lib/main.dart` — app entry point and Material 3 theme
- `lib/screens/registration_screen.dart` — registration form
- `lib/screens/details_screen.dart` — registration details view
- `test/widget_test.dart` — widget tests for validation and navigation

Requires Flutter 3.47 or newer: the app uses the `material_ui` package,
which replaces the deprecated `package:flutter/material.dart` import.

## Check and test

```bash
flutter analyze
flutter test
```

## Run in Chrome

From this directory, run:

```bash
flutter run -d chrome
```

## Prepare the Android platform

After installing Flutter, generate the Android project files with:

```bash
flutter create --platforms=android,web .
```

Then connect an Android device or start an emulator and run:

```bash
flutter run
```
