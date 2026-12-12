import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../data/demo_data.dart';
import '../models/appointment.dart';
import '../models/dental_service.dart';
import '../models/patient.dart';
import '../utils/formatters.dart';

/// In-memory app state: the registered patient and their bookings.
class ClinicStore extends ChangeNotifier {
  ClinicStore({DateTime Function()? clock, Random? random})
      : clock = clock ?? DateTime.now,
        _random = random ?? Random();

  static const int bookingWindowDays = 14;

  // Injectable so tests can fix "today".
  final DateTime Function() clock;
  final Random _random;
  final List<Appointment> _appointments = [];
  Patient? _patient;

  Patient? get patient => _patient;

  List<Appointment> get appointments => List.unmodifiable(_appointments);

  DateTime get today => dateOnly(clock());

  Appointment? get nextAppointment {
    final now = clock();
    final upcoming = _appointments
        .where((a) => a.dateTime.isAfter(now))
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return upcoming.isEmpty ? null : upcoming.first;
  }

  /// Bookable window: the next [bookingWindowDays] days, starting tomorrow.
  List<DateTime> get bookingDays => [
        for (var i = 1; i <= bookingWindowDays; i++) addDays(today, i),
      ];

  /// The clinic is closed on Sundays.
  bool isOpen(DateTime day) => day.weekday != DateTime.sunday;

  void register(Patient patient) {
    _patient = patient;
    notifyListeners();
  }

  /// The practice has one dentist, so any booking blocks the slot.
  bool isSlotTaken(DateTime day, TimeOfDay slot) {
    final dateTime = atTime(day, slot);
    return isDemoSlotBooked(day, slot) ||
        _appointments.any((a) => a.dateTime == dateTime);
  }

  bool hasFreeSlot(DateTime day) =>
      isOpen(day) &&
      slotGroups.any(
        (group) => group.slots.any((slot) => !isSlotTaken(day, slot)),
      );

  DateTime? get nextAvailable {
    for (final day in bookingDays) {
      if (!isOpen(day)) {
        continue;
      }
      for (final group in slotGroups) {
        for (final slot in group.slots) {
          if (!isSlotTaken(day, slot)) {
            return atTime(day, slot);
          }
        }
      }
    }
    return null;
  }

  Appointment book({
    required DentalService service,
    required VisitType visitType,
    required DateTime day,
    required TimeOfDay slot,
    String? concern,
  }) {
    if (!isOpen(day) || isSlotTaken(day, slot)) {
      throw StateError('This slot is no longer available.');
    }
    final appointment = Appointment(
      bookingId: _newBookingId(),
      patient: _patient!,
      doctor: dentist,
      service: service,
      visitType: visitType,
      dateTime: atTime(day, slot),
      concern: concern,
    );
    _appointments.add(appointment);
    notifyListeners();
    return appointment;
  }

  String _newBookingId() {
    while (true) {
      final id = 'BS-${1000 + _random.nextInt(9000)}';
      if (_appointments.every((a) => a.bookingId != id)) {
        return id;
      }
    }
  }
}

/// Makes the [ClinicStore] available to the widget tree.
class ClinicScope extends InheritedNotifier<ClinicStore> {
  const ClinicScope({
    super.key,
    required ClinicStore super.notifier,
    required super.child,
  });

  static ClinicStore of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<ClinicScope>()!.notifier!;
}
