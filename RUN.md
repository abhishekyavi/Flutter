# Run the CareWell Clinic demo app

## Start the app

From the project directory, run:

```bash
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 34381
```

### Run a doctor flavor

Add `-t` with the doctor's entrypoint:

```bash
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 34381 -t lib/main_drsharma.dart
flutter run -d web-server --web-hostname 0.0.0.0 --web-port 34381 -t lib/main_drpatel.dart
```

Without `-t`, `lib/main.dart` (CareWell Clinic) runs. See
[docs/FLAVORS.md](docs/FLAVORS.md) for Android `--flavor` builds.

## Open in the browser

After Flutter reports that the app is ready, open:

http://localhost:34381

## Flutter terminal commands

- `r` — hot reload
- `R` — hot restart
- `q` — stop the application
