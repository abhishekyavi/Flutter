import 'package:flutter_test/flutter_test.dart';
import 'package:hello_world/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('shows errors when the form is empty', (tester) async {
    await tester.pumpWidget(const RegistrationApp());

    await tester.tap(find.widgetWithText(ElevatedButton, 'Register'));
    await tester.pump();

    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Please enter your age'), findsOneWidget);
    expect(find.text('Please select a gender'), findsOneWidget);
  });

  testWidgets('rejects a non-numeric age', (tester) async {
    await tester.pumpWidget(const RegistrationApp());

    await tester.enterText(find.widgetWithText(TextFormField, 'Age'), 'abc');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Register'));
    await tester.pump();

    expect(find.text('Age must be a whole number'), findsOneWidget);
  });

  testWidgets('rejects an email with an empty domain label', (tester) async {
    await tester.pumpWidget(const RegistrationApp());

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email (optional)'),
      'asha@example..com',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Register'));
    await tester.pump();

    expect(find.text('Please enter a valid email address'), findsOneWidget);
  });

  testWidgets('submitting a valid form opens the details screen',
      (tester) async {
    await tester.pumpWidget(const RegistrationApp());

    await tester.enterText(find.widgetWithText(TextFormField, 'Name'), 'Asha');
    await tester.enterText(find.widgetWithText(TextFormField, 'Age'), '29');
    await tester.tap(find.text('Gender'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Female').last);
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email (optional)'),
      'asha@example.com',
    );
    await tester.tap(find.widgetWithText(ElevatedButton, 'Register'));
    await tester.pumpAndSettle();

    expect(find.text('Registration Details'), findsOneWidget);
    expect(find.text('Asha'), findsOneWidget);
    expect(find.text('29'), findsOneWidget);
    expect(find.text('Female'), findsOneWidget);
    expect(find.text('asha@example.com'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    expect(find.text('Register'), findsWidgets);
    expect(find.text('Registration Details'), findsNothing);
  });
}
