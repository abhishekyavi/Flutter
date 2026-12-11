import 'package:material_ui/material_ui.dart';

import 'screens/registration_screen.dart';

// Every Flutter app starts here. runApp displays the widget you pass to it.
void main() {
  runApp(const RegistrationApp());
}

// The root widget configures the theme and shows the registration form  first.
class RegistrationApp extends StatelessWidget {
  const RegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp provides common app features such as themes and navigation.
    return MaterialApp(
      title: 'Registration App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const RegistrationScreen(),
    );
  }
}
