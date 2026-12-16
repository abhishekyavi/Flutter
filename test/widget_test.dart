import 'package:flutter_test/flutter_test.dart';
import 'package:hello_world/config/brandings.dart';
import 'package:hello_world/config/doctor_branding.dart';
import 'package:hello_world/data/demo_data.dart';
import 'package:hello_world/main.dart';
import 'package:hello_world/widgets/slot_chip.dart';
import 'package:material_ui/material_ui.dart';

// Saturday, so tomorrow (Sunday) is closed and the first bookable day is Monday.
final _now = DateTime(2026, 12, 12, 10);
final _monday = DateTime(2026, 12, 14);
const _phone = Size(390, 844);

Future<void> _pumpApp(
  WidgetTester tester, {
  Size size = _phone,
  DoctorBranding? branding,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    branding == null
        ? ClinicApp(clock: () => _now)
        : ClinicApp(branding: branding, clock: () => _now),
  );
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> _openCreateAccount(WidgetTester tester) =>
    _tap(tester, find.text('Get Started'));

Future<void> _createDemoAccount(WidgetTester tester) async {
  await _openCreateAccount(tester);
  await _tap(tester, find.text('Fill demo data'));
  await _tap(tester, find.text('Create Account'));
}

String _slotLabel(TimeOfDay slot) {
  final hour = slot.hourOfPeriod == 0 ? 12 : slot.hourOfPeriod;
  final minute = slot.minute.toString().padLeft(2, '0');
  return '$hour:$minute ${slot.period == DayPeriod.am ? 'AM' : 'PM'}';
}

Iterable<TimeOfDay> get _allSlots => slotGroups.expand((group) => group.slots);

SlotChip _chip(WidgetTester tester, TimeOfDay slot) =>
    tester.widget(find.widgetWithText(SlotChip, _slotLabel(slot)));

ElevatedButton _confirmButton(WidgetTester tester) =>
    tester.widget(find.widgetWithText(ElevatedButton, 'Confirm Booking'));

void main() {
  final doctor = demoDoctors.first;
  final bookedSlot =
      _allSlots.firstWhere((slot) => isDemoSlotBooked(doctor, _monday, slot));
  final freeSlot =
      _allSlots.firstWhere((slot) => !isDemoSlotBooked(doctor, _monday, slot));

  group('Create account', () {
    testWidgets('shows errors when the form is empty', (tester) async {
      await _pumpApp(tester);
      await _openCreateAccount(tester);

      await _tap(tester, find.text('Create Account'));

      expect(find.text('Please enter your full name'), findsOneWidget);
      expect(find.text('Please enter your phone number'), findsOneWidget);
      expect(find.text('Please enter your email'), findsOneWidget);
      expect(find.text('Please select your date of birth'), findsOneWidget);
      expect(find.text('Please select a gender'), findsOneWidget);
      expect(find.text('Please create a password'), findsOneWidget);
    });

    testWidgets('rejects invalid phone, email and password', (tester) async {
      await _pumpApp(tester);
      await _openCreateAccount(tester);

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Phone number'),
        '12ab',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email'),
        'rohan@example..com',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Password'),
        'short',
      );
      await _tap(tester, find.text('Create Account'));

      expect(find.text('Enter a valid phone number'), findsOneWidget);
      expect(find.text('Enter a valid email address'), findsOneWidget);
      expect(
        find.text('Use at least 8 characters, including a number'),
        findsOneWidget,
      );
    });

    testWidgets('fill demo data, then create the account', (tester) async {
      await _pumpApp(tester);
      await _openCreateAccount(tester);

      await _tap(tester, find.text('Fill demo data'));

      expect(find.text(demoPatientName), findsOneWidget);
      expect(find.text(demoPatientPhone), findsOneWidget);
      expect(find.text(demoPatientEmail), findsOneWidget);
      expect(find.text('15 Jun 1990'), findsOneWidget);

      final button = find.text('Create Account');
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.text('Good morning,'), findsOneWidget);
      expect(find.text('Rohan'), findsOneWidget);
    });
  });

  group('Find a doctor', () {
    testWidgets('filters doctors by specialty and search', (tester) async {
      await _pumpApp(tester);
      await _createDemoAccount(tester);
      expect(find.text('${demoDoctors.length} found'), findsOneWidget);

      await _tap(tester, find.text('Cardiology'));
      expect(find.text('2 found'), findsOneWidget);
      expect(find.text('Dr. Arjun Kapoor'), findsOneWidget);
      expect(find.text('Dr. Vivek Rao'), findsOneWidget);
      expect(find.text('Dr. Meera Iyer'), findsNothing);

      await _tap(tester, find.text('All'));
      await tester.enterText(find.byType(TextField), 'sana');
      await tester.pumpAndSettle();
      expect(find.text('1 found'), findsOneWidget);
      expect(find.text('Dr. Sana Qureshi'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'zzz');
      await tester.pumpAndSettle();
      expect(find.text('No doctors found'), findsOneWidget);
    });
  });

  group('Booking', () {
    testWidgets('booked slots and closed days cannot be selected',
        (tester) async {
      await _pumpApp(tester);
      await _createDemoAccount(tester);
      await _tap(tester, find.text(doctor.name));

      expect(_chip(tester, bookedSlot).booked, isTrue);
      await _tap(tester, find.text(_slotLabel(bookedSlot)));
      expect(_chip(tester, bookedSlot).selected, isFalse);
      expect(_confirmButton(tester).onPressed, isNull);

      final semantics = tester.ensureSemantics();
      expect(
        tester
            .getSemantics(find.widgetWithText(SlotChip, _slotLabel(freeSlot))),
        matchesSemantics(
          label: _slotLabel(freeSlot),
          isButton: true,
          hasEnabledState: true,
          isEnabled: true,
          hasSelectedState: true,
          hasTapAction: true,
        ),
      );
      semantics.dispose();

      await _tap(tester, find.text(_slotLabel(freeSlot)));
      expect(_chip(tester, freeSlot).selected, isTrue);
      expect(_confirmButton(tester).onPressed, isNotNull);

      // Sunday is closed: tapping it keeps Monday and the chosen slot.
      await _tap(tester, find.text('Closed'));
      expect(
        find.text('Mon, 14 Dec 2026 • ${_slotLabel(freeSlot)}'),
        findsOneWidget,
      );
    });

    testWidgets('book a slot and see the confirmation', (tester) async {
      await _pumpApp(tester);
      await _createDemoAccount(tester);
      await _tap(tester, find.text(doctor.name));

      await _tap(tester, find.text(_slotLabel(freeSlot)));
      await tester.enterText(find.byType(TextField), 'Annual check-up');
      await _tap(tester, find.text('Confirm Booking'));

      expect(find.text('Appointment Confirmed!'), findsOneWidget);
      expect(find.textContaining(RegExp(r'CW-\d{4}')), findsOneWidget);
      expect(find.text(doctor.name), findsOneWidget);
      expect(find.text(doctor.specialty.title), findsOneWidget);
      expect(find.text('Mon, 14 Dec 2026'), findsOneWidget);
      expect(find.text(_slotLabel(freeSlot)), findsOneWidget);
      expect(find.text(demoPatientName), findsOneWidget);
      expect(find.text('₹${doctor.fee}'), findsOneWidget);
      expect(find.text(DoctorBrandings.carewell.address), findsOneWidget);
      expect(find.text('Annual check-up'), findsOneWidget);

      await _tap(tester, find.text('Add to Calendar'));
      expect(
        find.text('Add to Calendar is not available in this demo.'),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      await _tap(tester, find.text('Back to Home'));
      expect(find.text('Upcoming appointment'), findsOneWidget);

      // The slot just booked is no longer available.
      await _tap(tester, find.text(doctor.name).last);
      expect(_chip(tester, freeSlot).booked, isTrue);
    });
  });

  group('Branding', () {
    testWidgets('defaults to the CareWell branding', (tester) async {
      await _pumpApp(tester);
      final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(app.title, DoctorBrandings.carewell.clinicName);
      expect(find.text(DoctorBrandings.carewell.clinicName), findsOneWidget);
      expect(
        app.theme!.colorScheme.primary,
        DoctorBrandings.carewell.primaryColor,
      );
    });

    for (final branding in [
      DoctorBrandings.drSharma,
      DoctorBrandings.drPatel
    ]) {
      testWidgets(
          '${branding.tenantId} flavor shows its name, colors and '
          'address', (tester) async {
        await _pumpApp(tester, branding: branding);
        final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
        expect(app.title, branding.clinicName);
        expect(app.theme!.colorScheme.primary, branding.primaryColor);
        expect(app.theme!.colorScheme.secondary, branding.accentColor);
        expect(app.theme!.colorScheme.primaryContainer, branding.mintColor);
        expect(find.text(branding.clinicName), findsOneWidget);
        expect(find.text(branding.tagline), findsOneWidget);
        expect(
          find.text(DoctorBrandings.carewell.clinicName),
          findsNothing,
        );

        await _createDemoAccount(tester);
        await _tap(tester, find.text(doctor.name));
        await _tap(tester, find.text(_slotLabel(freeSlot)));
        await _tap(tester, find.text('Confirm Booking'));
        expect(find.text(branding.address), findsOneWidget);
      });
    }
  });

  group('Layout', () {
    for (final size in const [Size(360, 800), _phone, Size(820, 1180)]) {
      testWidgets('full flow has no overflow at ${size.width}x${size.height}',
          (tester) async {
        await _pumpApp(tester, size: size);
        await _openCreateAccount(tester);
        await _tap(tester, find.text('Create Account'));
        await _tap(tester, find.text('Fill demo data'));
        await _tap(tester, find.text('Create Account'));
        await _tap(tester, find.text(doctor.name));
        await _tap(tester, find.text(_slotLabel(freeSlot)));
        await _tap(tester, find.text('Confirm Booking'));
        expect(find.text('Appointment Confirmed!'), findsOneWidget);
      });
    }

    testWidgets('create account form fits with the keyboard open',
        (tester) async {
      await _pumpApp(tester, size: const Size(360, 800));
      await _openCreateAccount(tester);
      tester.view.viewInsets = const FakeViewPadding(bottom: 320);
      await tester.tap(find.widgetWithText(TextFormField, 'Full name'));
      await tester.pumpAndSettle();
      await _tap(tester, find.text('Create Account'));
      expect(find.text('Please create a password'), findsOneWidget);
    });
  });
}
