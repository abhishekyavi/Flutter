import 'package:material_ui/material_ui.dart';

import 'config/branding_scope.dart';
import 'config/brandings.dart';
import 'config/dentist_branding.dart';
import 'screens/welcome_screen.dart';
import 'state/clinic_store.dart';
import 'theme/app_theme.dart';

// Default (BrightSmile) entrypoint. Per-dentist flavors live in lib/main_*.dart.
void main() {
  runApp(const ClinicApp());
}

// The root widget owns the in-memory store and starts on the welcome screen.
class ClinicApp extends StatefulWidget {
  const ClinicApp({
    super.key,
    this.branding = DentistBrandings.brightSmile,
    this.clock,
  });

  /// Clinic, dentist and colors for this build flavor.
  final DentistBranding branding;

  /// Overrides "now"; used by tests.
  final DateTime Function()? clock;

  @override
  State<ClinicApp> createState() => _ClinicAppState();
}

class _ClinicAppState extends State<ClinicApp> {
  late final ClinicStore _store = ClinicStore(
    dentist: widget.branding.dentist,
    bookingIdPrefix: widget.branding.bookingIdPrefix,
    clock: widget.clock,
  );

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
