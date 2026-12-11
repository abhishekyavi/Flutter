# Clinic Appointments

A Flutter and Dart app for a doctor's clinic, with three screens:

1. **Patient Registration** — name, age, gender, phone and an optional email,
   all validated.
2. **Book Appointment** — pick a doctor, a date (from tomorrow up to 30 days
   ahead; the clinic is closed on Sundays), a 30-minute time slot and an
   optional reason for the visit.
3. **Your Appointment** — confirms the booking and shows the appointment date,
   time, doctor and patient details.

Data is kept in memory only; the doctor list is sample data in
`lib/models/doctor.dart`.

## Project structure

- `lib/main.dart` — app entry point and Material 3 theme
- `lib/models/` — `Patient`, `Doctor` (with the sample `clinicDoctors`) and `Appointment`
- `lib/screens/registration_screen.dart` — patient registration form
- `lib/screens/book_appointment_screen.dart` — doctor, date and time slot selection
- `lib/screens/appointment_screen.dart` — appointment confirmation
- `test/widget_test.dart` — widget tests for validation and the booking flow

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
