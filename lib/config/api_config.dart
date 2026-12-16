/// Where the app finds the clinic backend (`abhishekyavi/brightsmile-backend`).
///
/// Defaults to the backend running on this machine. Override at build time:
/// `flutter run --dart-define=API_BASE_URL=http://10.0.2.2:8080` (Android
/// emulator) or `--dart-define=USE_DEMO_DATA=true` (no backend, in-memory data).
abstract final class ApiConfig {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:8080',
  );

  static const bool useDemoData = bool.fromEnvironment('USE_DEMO_DATA');
}
