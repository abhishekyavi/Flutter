# Per-dentist flavors

One codebase builds a separately branded patient app for each dentist. Each
flavor has:

- a `DentistBranding` entry in `lib/config/brandings.dart`: tenant ID, clinic
  name and short name, tagline, address, opening hours, booking ID prefix,
  the dentist's profile (`Doctor`), patient testimonials and brand colors,
- a Dart entrypoint in `lib/` that passes that branding to `ClinicApp`,
- (Android) a Gradle product flavor with its own `applicationId`, app name
  and launcher icon.

Dental services, time slots, the smile gallery, visit tips, FAQs, past
visits and the demo patient are shared by every flavor
(`lib/data/demo_data.dart`).

| Flavor     | Entrypoint               | Branding                       | Booking IDs | Android `applicationId`   |
| ---------- | ------------------------ | ------------------------------ | ----------- | ------------------------- |
| (default)  | `lib/main.dart`          | `DentistBrandings.brightSmile` | `BS-1234`   | project default           |
| `drsharma` | `lib/main_drsharma.dart` | `DentistBrandings.drSharma`    | `SD-1234`   | `com.clinicbook.drsharma` |
| `drpatel`  | `lib/main_drpatel.dart`  | `DentistBrandings.drPatel`     | `PS-1234`   | `com.clinicbook.drpatel`  |
| `drsunil`  | `lib/main_drsunil.dart`  | `DentistBrandings.faciomax`    | `FM-1234`   | `com.clinicbook.drsunil`  |

Optional per-flavor fields:

- `services`: the flavor's own treatment list (defaults to the shared
  `dentalServices`). Codes must match the clinic's services on the backend.
  FacioMax uses `faciomaxServices` (`lib/data/faciomax_services.dart`).
- `DentalService.consultationOnly`: the price is a consultation fee, so cards
  show "Consultation ₹500" instead of "From ₹…" and no treatment price.
- `logoAsset`: a wide logo shown on the welcome screen instead of the tooth
  mark and clinic name.
- `Doctor.photoAsset`: the dentist's photo instead of initials.
- `Doctor.rating`, `reviewCount`, `patientsTreated`: leave null for a real
  clinic until you have real numbers; they are then hidden. Empty
  `testimonials` hides "What patients say".

Assets live under `assets/brands/<flavor>/` and are listed in `pubspec.yaml`.

## How branding reaches the UI

- `ClinicApp(branding: ...)` builds the theme with
  `AppTheme.fromBranding(branding)`, uses `branding.clinicName` as the app
  title, and creates `ClinicStore` with `branding.dentist` and
  `branding.bookingIdPrefix`.
- `BrandingScope` (`lib/config/branding_scope.dart`) exposes the branding to
  the widget tree. Screens read the clinic name, tagline, address, hours,
  dentist, testimonials and `heroGradient` from `BrandingScope.of(context)`.
  Outside a scope it falls back to `DentistBrandings.brightSmile`.
- Brand colors in widgets come from `Theme.of(context).colorScheme`:
  `primary` = `primaryColor`, `secondary` = `accentColor`,
  `primaryContainer` = `mintColor`. Neutral colors (text, border,
  background, surface, success, star, disabled, aqua) stay in `AppColors`.
- `web/index.html`'s `<title>` is static ("BrightSmile Dental Care"); the
  title shown at runtime comes from `MaterialApp.title`.

## Run a flavor (Dart only — works today, including on web)

```bash
flutter run -t lib/main.dart            # BrightSmile Dental Care (default)
flutter run -t lib/main_drsharma.dart   # Sharma Dental Care
flutter run -t lib/main_drpatel.dart    # Patel Smile Studio
flutter run -t lib/main_drsunil.dart    # FacioMax Dental Clinic

# Chrome / web server
flutter run -d chrome -t lib/main_drsharma.dart
flutter run -d chrome -t lib/main_drpatel.dart
flutter build web -t lib/main_drpatel.dart
```

Without platform folders, `-t` alone selects the branding. The Gradle
flavors below are needed only for separate installable Android apps (own
package ID, app name and icon).

## Android product flavors

The repo has no `android/` folder yet. Generate it first:

```bash
flutter create --platforms=android .
```

Then add this inside the `android { ... }` block of
`android/app/build.gradle`:

```groovy
android {
    // ...existing config...

    flavorDimensions "dentist"

    productFlavors {
        drsharma {
            dimension "dentist"
            applicationId "com.clinicbook.drsharma"
            resValue "string", "app_name", "Sharma Dental Care"
        }
        drpatel {
            dimension "dentist"
            applicationId "com.clinicbook.drpatel"
            resValue "string", "app_name", "Patel Smile Studio"
        }
        drsunil {
            dimension "dentist"
            applicationId "com.clinicbook.drsunil"
            resValue "string", "app_name", "FacioMax"
        }
    }
}
```

If the generated file is `android/app/build.gradle.kts` (Kotlin DSL), use:

```kotlin
android {
    // ...existing config...

    flavorDimensions += "dentist"

    productFlavors {
        create("drsharma") {
            dimension = "dentist"
            applicationId = "com.clinicbook.drsharma"
            resValue("string", "app_name", "Sharma Dental Care")
        }
        create("drpatel") {
            dimension = "dentist"
            applicationId = "com.clinicbook.drpatel"
            resValue("string", "app_name", "Patel Smile Studio")
        }
        create("drsunil") {
            dimension = "dentist"
            applicationId = "com.clinicbook.drsunil"
            resValue("string", "app_name", "FacioMax")
        }
    }
}
```

### Per-flavor app name

In `android/app/src/main/AndroidManifest.xml`, change the hard-coded label
so it uses the `app_name` resource that each flavor defines:

```xml
<application
    android:label="@string/app_name"
    ...>
```

### Per-flavor launcher icons

Gradle merges `src/<flavor>/res` over `src/main/res`, so put each dentist's
icons in a flavor source set with the same file names as the defaults:

```
android/app/src/drsharma/res/mipmap-mdpi/ic_launcher.png
android/app/src/drsharma/res/mipmap-hdpi/ic_launcher.png
android/app/src/drsharma/res/mipmap-xhdpi/ic_launcher.png
android/app/src/drsharma/res/mipmap-xxhdpi/ic_launcher.png
android/app/src/drsharma/res/mipmap-xxxhdpi/ic_launcher.png
android/app/src/drpatel/res/mipmap-*/ic_launcher.png
android/app/src/drsunil/res/mipmap-*/ic_launcher.png
```

(`flutter_launcher_icons` can generate these per flavor from one source
image if you prefer.)

### Run and build Android flavors

Always pass both `--flavor` and the matching `-t` entrypoint:

```bash
flutter run --flavor drsharma -t lib/main_drsharma.dart
flutter run --flavor drpatel  -t lib/main_drpatel.dart
flutter run --flavor drsunil  -t lib/main_drsunil.dart

flutter build appbundle --flavor drsharma -t lib/main_drsharma.dart
flutter build appbundle --flavor drpatel  -t lib/main_drpatel.dart
flutter build appbundle --flavor drsunil  -t lib/main_drsunil.dart

flutter build apk --flavor drsharma -t lib/main_drsharma.dart
```

Once product flavors exist, Android builds need `--flavor`; plain
`flutter run` without it fails. Add a default flavor (e.g. `brightsmile`) if you
want one.

## Checklist: add a new dentist

Example: Dr. Rao (dentist), tenant ID `dr-rao`, flavor `drrao`.

1. **Branding** — add a `DentistBranding` to `lib/config/brandings.dart`
   (`tenantId`, `clinicName`, `clinicShortName`, `tagline`, `address`,
   `clinicHours`, a unique `bookingIdPrefix`, the `dentist` profile,
   `testimonials` that name that dentist, and `primaryColor`,
   `primaryDarkColor`, `primaryLightColor`, `accentColor`, `mintColor`)
   and add it to `DentistBrandings.all`. If the dentist offers their own
   treatments, set `services` (see FacioMax), and add `logoAsset` /
   `Doctor.photoAsset` with the files under `assets/brands/<flavor>/`.
2. **Entrypoint** — create `lib/main_drrao.dart`:

   ```dart
   import 'package:material_ui/material_ui.dart';

   import 'config/brandings.dart';
   import 'main.dart';

   void main() {
     runApp(const ClinicApp(branding: DentistBrandings.drRao));
   }
   ```

3. **Gradle flavor** — add a `drrao` entry under `productFlavors` with
   `applicationId "com.clinicbook.drrao"` and
   `resValue "string", "app_name", "<Clinic name>"`.
4. **Icons** — add launcher icons under
   `android/app/src/drrao/res/mipmap-*/ic_launcher.png`.
5. **Check** — `flutter run -t lib/main_drrao.dart`, then
   `flutter analyze` and `flutter test`. The `Branding` group in
   `test/widget_test.dart` runs for every entry in `DentistBrandings.all`,
   so the new dentist is tested automatically.
