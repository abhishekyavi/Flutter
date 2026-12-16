import 'package:material_ui/material_ui.dart';

import 'config/branding_scope.dart';
import 'config/brandings.dart';
import 'config/doctor_branding.dart';
import 'screens/welcome_screen.dart';
import 'state/clinic_store.dart';
import 'theme/app_theme.dart';

// Default (CareWell) entrypoint. Per-doctor flavors live in lib/main_*.dart.
void main() {
  runApp(const ClinicApp());
}

// The root widget owns the in-memory store and starts on the welcome screen.
class ClinicApp extends StatefulWidget {
  const ClinicApp({
    super.key,
    this.branding = DoctorBrandings.carewell,
    this.clock,
  });

  /// Clinic name, address and colors for this build flavor.
  final DoctorBranding branding;

  /// Overrides "now"; used by tests.
  final DateTime Function()? clock;

  @override
  State<ClinicApp> createState() => _ClinicAppState();
}

class _ClinicAppState extends State<ClinicApp> {
  late final ClinicStore _store = ClinicStore(clock: widget.clock);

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
