import 'package:material_ui/material_ui.dart';

import 'data/demo_data.dart';
import 'screens/welcome_screen.dart';
import 'state/clinic_store.dart';
import 'theme/app_theme.dart';

// Every Flutter app starts here. runApp displays the widget you pass to it.
void main() {
  runApp(const ClinicApp());
}

// The root widget owns the in-memory store and starts on the welcome screen.
class ClinicApp extends StatefulWidget {
  const ClinicApp({super.key, this.clock});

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
    return ClinicScope(
      notifier: _store,
      child: MaterialApp(
        title: clinicName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        home: const WelcomeScreen(),
      ),
    );
  }
}
