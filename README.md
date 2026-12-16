# CareWell Clinic (demo)

A polished Flutter demo of a clinic app, built to show doctors what patient
sign-up and appointment booking could look like. **Demo only:** every doctor,
patient, address and booking is fictional, nothing is sent to a server, and
all data is lost when the app restarts.

## Screenshots

The same app built for three doctors (see [Run a doctor flavor](#run-a-doctor-flavor)).

| | CareWell Clinic (default) | Sharma Dental Care | Patel Smile Studio |
|---|---|---|---|
| **Welcome** | <img src="docs/screenshots/carewell-1-welcome.png" width="220" alt="carewell Welcome"> | <img src="docs/screenshots/dr-sharma-1-welcome.png" width="220" alt="dr-sharma Welcome"> | <img src="docs/screenshots/dr-patel-1-welcome.png" width="220" alt="dr-patel Welcome"> |
| **Find a doctor** | <img src="docs/screenshots/carewell-2-home.png" width="220" alt="carewell Find a doctor"> | <img src="docs/screenshots/dr-sharma-2-home.png" width="220" alt="dr-sharma Find a doctor"> | <img src="docs/screenshots/dr-patel-2-home.png" width="220" alt="dr-patel Find a doctor"> |
| **Doctor profile** | <img src="docs/screenshots/carewell-3-doctor.png" width="220" alt="carewell Doctor profile"> | <img src="docs/screenshots/dr-sharma-3-doctor.png" width="220" alt="dr-sharma Doctor profile"> | <img src="docs/screenshots/dr-patel-3-doctor.png" width="220" alt="dr-patel Doctor profile"> |
| **Confirmation** | <img src="docs/screenshots/carewell-4-confirmation.png" width="220" alt="carewell Confirmation"> | <img src="docs/screenshots/dr-sharma-4-confirmation.png" width="220" alt="dr-sharma Confirmation"> | <img src="docs/screenshots/dr-patel-4-confirmation.png" width="220" alt="dr-patel Confirmation"> |

## Screens

1. **Welcome** — CareWell Clinic branding, value statement, *Get Started*.
2. **Create Account** — name, phone, email, date of birth, gender and password,
   with inline validation, a simulated 1-second sign-up and a
   **Fill demo data** shortcut.
3. **Find a Doctor & Book** — greeting, search, specialty chips and doctor
   cards (experience, rating, fee, next available slot). Tapping a doctor
   opens their profile with a 14-day date strip (Sundays closed), Morning /
   Afternoon / Evening slots (some already booked), an optional reason and a
   sticky *Confirm Booking* button.
4. **Booking Confirmation** — animated check mark, booking ID (e.g.
   `CW-2481`) and a ticket with doctor, date, time, clinic address, fee and
   patient. *Add to Calendar* and *Get Directions* are demo-only.

## 1-minute demo script

1. Tap **Get Started**.
2. Tap **Fill demo data**, then **Create Account**.
3. Tap a specialty chip such as **Cardiology**, then tap a doctor card.
4. Pick a date and a free time slot (struck-through slots are already booked).
5. Tap **Confirm Booking** to show the confirmation ticket.
6. Tap **Back to Home**: the upcoming appointment now shows on the home
   screen, and that slot is no longer bookable.

## Project structure

- `lib/main.dart` — default (CareWell) entry point; owns the in-memory
  `ClinicStore`
- `lib/main_drsharma.dart`, `lib/main_drpatel.dart` — per-doctor flavor
  entry points
- `lib/config/` — `DoctorBranding`, the `DoctorBrandings` list and
  `BrandingScope`
- `lib/screens/` — `WelcomeScreen`, `CreateAccountScreen`, `HomeScreen`,
  `DoctorDetailScreen`, `ConfirmationScreen`
- `lib/models/` — `Patient`, `Doctor` (with `Specialty`) and `Appointment`
- `lib/data/demo_data.dart` — all fictional doctors, slots and demo values
- `lib/state/clinic_store.dart` — registered patient, bookings and slot rules
- `lib/theme/app_theme.dart` — `AppTheme.fromBranding`, neutral colors and
  spacing
- `docs/screenshots/` — README screenshots for each doctor flavor
- `docs/FLAVORS.md` — per-doctor flavors, Android Gradle setup and the
  add-a-doctor checklist
- `lib/widgets/` — doctor card, slot chip, primary button, section header
- `assets/fonts/` — Poppins (SIL Open Font License, see `OFL.txt`)
- `test/widget_test.dart` — widget tests for the full flow and layouts

Requires Flutter 3.47 or newer: the app uses the `material_ui` package,
which replaces the deprecated `package:flutter/material.dart` import.

## Check and test

```bash
flutter analyze
flutter test
flutter build web
```

## Run in Chrome

```bash
flutter run -d chrome
```

For the best demo, open Chrome DevTools' device toolbar and choose a phone
size such as 390×844. On wider screens the content stays centered at phone
width.

## Run a doctor flavor

Each doctor gets their own branded app from this codebase:

```bash
flutter run -d chrome                               # CareWell (default)
flutter run -d chrome -t lib/main_drsharma.dart     # Sharma Dental Care
flutter run -d chrome -t lib/main_drpatel.dart      # Patel Smile Studio
```

See [docs/FLAVORS.md](docs/FLAVORS.md) for Android product flavors
(`--flavor drsharma`), per-flavor app IDs and icons, and how to add a doctor.

## Run on Android

After installing Flutter, generate the Android project files with:

```bash
flutter create --platforms=android,web .
```

Then connect an Android device or start an emulator and run:

```bash
flutter run
```
