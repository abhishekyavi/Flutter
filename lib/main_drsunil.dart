import 'package:material_ui/material_ui.dart';

import 'config/brandings.dart';
import 'main.dart';

// Flavor entrypoint: flutter run -t lib/main_drsunil.dart
void main() {
  runApp(const ClinicApp(branding: DentistBrandings.faciomax));
}
