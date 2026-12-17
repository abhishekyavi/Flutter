import 'package:material_ui/material_ui.dart';

import 'config/api_config.dart';
import 'config/branding_scope.dart';
import 'config/brandings.dart';
import 'config/dentist_branding.dart';
import 'data/api_clinic_backend.dart';
import 'data/clinic_backend.dart';
import 'data/demo_clinic_backend.dart';
import 'screens/welcome_screen.dart';
import 'state/clinic_store.dart';
import 'theme/app_theme.dart';

// Default (BrightSmile) entrypoint. Per-dentist flavors live in lib/main_*.dart.
void main() {
  runApp(const ClinicApp());
}

// The root widget owns the store and starts on the welcome screen.
class ClinicApp extends StatefulWidget {
  const ClinicApp({
    super.key,
    this.branding = DentistBrandings.brightSmile,
    this.clock,
    this.backend,
  });

  /// Clinic, dentist and colors for this build flavor.
  final DentistBranding branding;

  /// Overrides "now"; used by tests.
  final DateTime Function()? clock;

  /// Overrides the data source; defaults to the backend at
  /// [ApiConfig.baseUrl], using the branding's `tenantId` as the clinic slug.
  final ClinicBackend? backend;

  @override
  State<ClinicApp> createState() => _ClinicAppState();
}

class _ClinicAppState extends State<ClinicApp> {
  late final ClinicStore _store = ClinicStore(
    backend: widget.backend ?? _defaultBackend(),
    services: widget.branding.services,
    clock: widget.clock,
  );

  ClinicBackend _defaultBackend() {
    final branding = widget.branding;
    if (ApiConfig.useDemoData) {
      return DemoClinicBackend(
        dentist: branding.dentist,
        bookingIdPrefix: branding.bookingIdPrefix,
        services: branding.services,
        clock: widget.clock,
      );
    }
    return ApiClinicBackend(
      baseUrl: ApiConfig.baseUrl,
      slug: branding.tenantId,
      dentist: branding.dentist,
      services: branding.services,
    );
  }

  @override
  void dispose() {
    _store.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final branding = widget.branding;
    return BrandingScope(
      branding: branding,
      child: ClinicScope(
        notifier: _store,
        child: MaterialApp(
          title: branding.clinicName,
          debugShowCheckedModeBanner: false,
          theme: AppTheme.fromBranding(branding),
          home: const WelcomeScreen(),
        ),
      ),
    );
  }
}
