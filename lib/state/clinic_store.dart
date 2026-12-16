import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../data/demo_data.dart';
import '../models/appointment.dart';
import '../models/dental_service.dart';
import '../models/doctor.dart';
import '../models/patient.dart';
import '../utils/formatters.dart';

/// In-memory app state: the registered patient and their bookings.
class ClinicStore extends ChangeNotifier {
  ClinicStore({
    required this.dentist,
    required this.bookingIdPrefix,
    DateTime Function()? clock,
    Random? random,
  })  : clock = clock ?? DateTime.now,
        _random = random ?? Random();

  static const int bookingWindowDays = 14;

  /// The practice's single dentist, from the active branding.
  final Doctor dentist;

  /// Booking IDs look like `<prefix>-1234`.
  final String bookingIdPrefix;

  // Injectable so tests can fix "today".
  final DateTime Function() clock;
  final Random _random;
  final List<Appointment> _appointments = [];
  Patient? _patient;

  Patient? get patient => _patient;

  List<Appointment> get appointments => List.unmodifiable(_appointments);

  DateTime get today => dateOnly(clock());

  /// Confirmed bookings still ahead, soonest first.
  List<Appointment> get upcomingAppointments {
    final now = clock();
    return _appointments
        .where(
          (a) => a.status == BookingStatus.confirmed && a.dateTime.isAfter(now),
        )
        .toList()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));
  }

  /// Completed, cancelled or elapsed bookings, most recent first.
  List<Appointment> get pastAppointments {
    final now = clock();
    return [
      for (final a in _appointments)
        if (a.status != BookingStatus.confirmed)
          a
        // A confirmed visit whose time has passed counts as completed.
        else if (!a.dateTime.isAfter(now))
          a.copyWith(status: BookingStatus.completed),
    ]..sort((a, b) => b.dateTime.compareTo(a.dateTime));
  }

  Appointment? get nextAppointment {
    final upcoming = upcomingAppointments;
    return upcoming.isEmpty ? null : upcoming.first;
  }

  Appointment? appointmentById(String bookingId) {
    for (final a in [...upcomingAppointments, ...pastAppointments]) {
      if (a.bookingId == bookingId) {
        return a;
      }
    }
    return null;
  }

  /// Bookable window: the next [bookingWindowDays] days, starting tomorrow.
  List<DateTime> get bookingDays => [
        for (var i = 1; i <= bookingWindowDays; i++) addDays(today, i),
      ];

  /// The clinic is closed on Sundays.
  bool isOpen(DateTime day) => day.weekday != DateTime.sunday;

  /// Registers [patient] and adds the fictional past visits from demo data.
  void register(Patient patient) {
    _patient = patient;
    _appointments
      ..clear()
      ..addAll([
        for (final visit in pastVisits)
          Appointment(
            bookingId: '$bookingIdPrefix-${visit.bookingNumber}',
            patient: patient,
            doctor: dentist,
            service: dentalServices.firstWhere((s) => s.id == visit.serviceId),
            visitType: visit.visitType,
            dateTime: atTime(addDays(today, -visit.daysAgo), visit.time),
            concern: visit.concern,
            status: BookingStatus.completed,
          ),
      ]);
    notifyListeners();
  }

  /// The practice has one dentist, so any booking blocks the slot.
  bool isSlotTaken(DateTime day, TimeOfDay slot) {
    final dateTime = atTime(day, slot);
    return isDemoSlotBooked(day, slot) ||
        _appointments.any(
          (a) => a.status != BookingStatus.cancelled && a.dateTime == dateTime,
        );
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

  void cancel(String bookingId) {
    final index = _appointments.indexWhere((a) => a.bookingId == bookingId);
    if (index == -1) {
      return;
    }
    _appointments[index] =
        _appointments[index].copyWith(status: BookingStatus.cancelled);
    notifyListeners();
  }

  String _newBookingId() {
    while (true) {
      final id = '$bookingIdPrefix-${1000 + _random.nextInt(9000)}';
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
