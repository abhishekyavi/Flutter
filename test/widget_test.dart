import 'package:flutter_test/flutter_test.dart';
import 'package:hello_world/main.dart';
import 'package:hello_world/models/patient.dart';
import 'package:hello_world/screens/book_appointment_screen.dart';
import 'package:material_ui/material_ui.dart';

const _patient = Patient(
  name: 'Asha',
  age: 29,
  gender: 'Female',
  phone: '9876543210',
);

void _useTallScreen(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> _register(WidgetTester tester) async {
  await tester.enterText(find.widgetWithText(TextFormField, 'Name'), 'Asha');
  await tester.enterText(find.widgetWithText(TextFormField, 'Age'), '29');
  await tester.tap(find.text('Gender'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Female').last);
  await tester.pumpAndSettle();
  await tester.enterText(
    find.widgetWithText(TextFormField, 'Phone'),
    '98765 43210',
  );
  await tester
      .tap(find.widgetWithText(ElevatedButton, 'Register & Book Appointment'));
  await tester.pumpAndSettle();
}

void main() {
  group('Patient registration', () {
    testWidgets('shows errors when the form is empty', (tester) async {
      _useTallScreen(tester);
      await tester.pumpWidget(const ClinicApp());

      await tester.tap(
          find.widgetWithText(ElevatedButton, 'Register & Book Appointment'));
      await tester.pump();

      expect(find.text('Please enter your name'), findsOneWidget);
      expect(find.text('Please enter your age'), findsOneWidget);
      expect(find.text('Please select a gender'), findsOneWidget);
      expect(find.text('Please enter your phone number'), findsOneWidget);
    });

    testWidgets('rejects invalid age, phone and email', (tester) async {
      _useTallScreen(tester);
      await tester.pumpWidget(const ClinicApp());

      await tester.enterText(find.widgetWithText(TextFormField, 'Age'), 'abc');
      await tester.enterText(
          find.widgetWithText(TextFormField, 'Phone'), '12ab');
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email (optional)'),
        'asha@example..com',
      );
      await tester.tap(
          find.widgetWithText(ElevatedButton, 'Register & Book Appointment'));
      await tester.pump();

      expect(find.text('Age must be a whole number'), findsOneWidget);
      expect(find.text('Please enter a valid phone number'), findsOneWidget);
      expect(find.text('Please enter a valid email address'), findsOneWidget);
    });
  });

  group('Book appointment', () {
    testWidgets('requires doctor, date and time slot', (tester) async {
      _useTallScreen(tester);
      await tester.pumpWidget(
        const MaterialApp(home: BookAppointmentScreen(patient: _patient)),
      );

      await tester.tap(find.widgetWithText(ElevatedButton, 'Book Appointment'));
      await tester.pump();

      expect(find.text('Please choose a doctor'), findsOneWidget);
      expect(find.text('Please choose a date'), findsOneWidget);
      expect(find.text('Please choose a time slot'), findsOneWidget);
    });

    testWidgets('first bookable day skips Sunday', (tester) async {
      _useTallScreen(tester);
      // Saturday, so tomorrow is a Sunday and the clinic is closed.
      await tester.pumpWidget(
        MaterialApp(
          home: BookAppointmentScreen(
            patient: _patient,
            clock: () => DateTime(2026, 12, 12, 10),
          ),
        ),
      );

      await tester.tap(find.byIcon(Icons.calendar_today));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(find.text('Monday, December 14, 2026'), findsOneWidget);
    });
  });

  testWidgets('register, book and see the appointment', (tester) async {
    _useTallScreen(tester);
    await tester.pumpWidget(const ClinicApp());

    await _register(tester);
    expect(find.text('Hello Asha, choose your appointment'), findsOneWidget);

    await tester.tap(find.text('Doctor'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dr. Anita Rao — Dermatologist').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.calendar_today));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('10:30 AM'));
    await tester.pump();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Reason for visit (optional)'),
      'Skin rash',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Book Appointment'));
    await tester.pumpAndSettle();

    expect(find.text('Appointment confirmed'), findsOneWidget);
    expect(find.text('10:30 AM'), findsOneWidget);
    expect(find.text('Dr. Anita Rao — Dermatologist'), findsOneWidget);
    expect(find.text('Asha, 29, Female'), findsOneWidget);
    expect(find.text('98765 43210'), findsOneWidget);
    expect(find.text('Skin rash'), findsOneWidget);
    expect(find.text('Email'), findsNothing);
  });
}
