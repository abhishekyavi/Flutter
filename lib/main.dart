import 'package:material_ui/material_ui.dart';

import 'screens/registration_screen.dart';

// Every Flutter app starts here. runApp displays the widget you pass to it.
void main() {
  runApp(const ClinicApp());
}

// The root widget configures the theme and starts with patient registration.
class ClinicApp extends StatelessWidget {
  const ClinicApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp provides common app features such as themes and navigation.
    return MaterialApp(
      title: 'Clinic Appointments',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const RegistrationScreen(),
    );
  }
}
