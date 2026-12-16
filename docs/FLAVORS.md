# Per-doctor flavors

One codebase builds a separately branded app for each doctor. Each flavor
has:

- a `DoctorBranding` entry in `lib/config/brandings.dart` (tenant ID, clinic
  name, tagline, address and brand colors),
- a Dart entrypoint in `lib/` that passes that branding to `ClinicApp`,
- (Android) a Gradle product flavor with its own `applicationId`, app name
  and launcher icon.

| Flavor     | Entrypoint               | Branding                     | Android `applicationId` |
| ---------- | ------------------------ | ---------------------------- | ----------------------- |
| (default)  | `lib/main.dart`          | `DoctorBrandings.carewell`   | project default         |
| `drsharma` | `lib/main_drsharma.dart` | `DoctorBrandings.drSharma`   | `com.carewell.drsharma` |
| `drpatel`  | `lib/main_drpatel.dart`  | `DoctorBrandings.drPatel`    | `com.carewell.drpatel`  |

## How branding reaches the UI

- `ClinicApp(branding: ...)` builds the theme with
  `AppTheme.fromBranding(branding)` and uses `branding.clinicName` as the app
  title.
- `BrandingScope` (`lib/config/branding_scope.dart`) exposes the branding to
  the widget tree. Screens read `BrandingScope.of(context).clinicName`,
  `.tagline` and `.address`, and the gradient colors.
- Brand colors in widgets come from `Theme.of(context).colorScheme`:
  `primary` = `primaryColor`, `secondary` = `accentColor`,
  `primaryContainer` = `mintColor`. Neutral colors (text, border,
  background, success, star) stay in `AppColors`.

## Run a flavor (Dart only — works today, including on web)

```bash
flutter run -t lib/main.dart            # CareWell (default)
flutter run -t lib/main_drsharma.dart   # Sharma Dental Care
flutter run -t lib/main_drpatel.dart    # Patel Smile Studio

# Chrome / web server
flutter run -d chrome -t lib/main_drsharma.dart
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

    flavorDimensions "doctor"

    productFlavors {
        drsharma {
            dimension "doctor"
            applicationId "com.carewell.drsharma"
            resValue "string", "app_name", "Sharma Dental Care"
        }
        drpatel {
            dimension "doctor"
            applicationId "com.carewell.drpatel"
            resValue "string", "app_name", "Patel Smile Studio"
        }
    }
}
```

If the generated file is `android/app/build.gradle.kts` (Kotlin DSL), use:

```kotlin
android {
    // ...existing config...

    flavorDimensions += "doctor"

    productFlavors {
        create("drsharma") {
            dimension = "doctor"
            applicationId = "com.carewell.drsharma"
            resValue("string", "app_name", "Sharma Dental Care")
        }
        create("drpatel") {
            dimension = "doctor"
            applicationId = "com.carewell.drpatel"
            resValue("string", "app_name", "Patel Smile Studio")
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

Gradle merges `src/<flavor>/res` over `src/main/res`, so put each doctor's
icons in a flavor source set with the same file names as the defaults:

```
android/app/src/drsharma/res/mipmap-mdpi/ic_launcher.png
android/app/src/drsharma/res/mipmap-hdpi/ic_launcher.png
android/app/src/drsharma/res/mipmap-xhdpi/ic_launcher.png
android/app/src/drsharma/res/mipmap-xxhdpi/ic_launcher.png
android/app/src/drsharma/res/mipmap-xxxhdpi/ic_launcher.png
android/app/src/drpatel/res/mipmap-*/ic_launcher.png
```

(`flutter_launcher_icons` can generate these per flavor from one source
image if you prefer.)

### Run and build Android flavors

Always pass both `--flavor` and the matching `-t` entrypoint:

```bash
flutter run --flavor drsharma -t lib/main_drsharma.dart
flutter run --flavor drpatel  -t lib/main_drpatel.dart

flutter build appbundle --flavor drsharma -t lib/main_drsharma.dart
flutter build appbundle --flavor drpatel  -t lib/main_drpatel.dart

flutter build apk --flavor drsharma -t lib/main_drsharma.dart
```

Once product flavors exist, Android builds need `--flavor`; plain
`flutter run` without it fails. Add a default flavor (e.g. `carewell`) if you
want one.

## Checklist: add a new doctor

Example: Dr. Rao, tenant ID `dr-rao`, flavor `drrao`.

1. **Branding** — add a `DoctorBranding` to `lib/config/brandings.dart`
   (`tenantId`, `clinicName`, `tagline`, `address`, `primaryColor`,
   `primaryDarkColor`, `accentColor`, `mintColor`) and add it to
   `DoctorBrandings.all`.
2. **Entrypoint** — create `lib/main_drrao.dart`:

   ```dart
   import 'package:material_ui/material_ui.dart';

   import 'config/brandings.dart';
   import 'main.dart';

   void main() {
     runApp(const ClinicApp(branding: DoctorBrandings.drRao));
   }
   ```

3. **Gradle flavor** — add a `drrao` entry under `productFlavors` with
   `applicationId "com.carewell.drrao"` and
   `resValue "string", "app_name", "<Clinic name>"`.
4. **Icons** — add launcher icons under
   `android/app/src/drrao/res/mipmap-*/ic_launcher.png`.
5. **Check** — `flutter run -t lib/main_drrao.dart`, then
   `flutter analyze` and `flutter test`; optionally add the branding to the
   flavor tests in `test/widget_test.dart`.
