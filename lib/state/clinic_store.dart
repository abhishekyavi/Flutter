import 'package:material_ui/material_ui.dart';

import '../data/clinic_backend.dart';
import '../data/demo_data.dart';
import '../models/appointment.dart';
import '../models/dental_service.dart';
import '../models/patient.dart';
import '../utils/formatters.dart';

/// App state: the signed-in patient, their bookings and the slots on screen.
///
/// Data comes from a [ClinicBackend]: the local Java backend by default, or
/// the in-memory demo clinic in tests.
class ClinicStore extends ChangeNotifier {
  ClinicStore({
    required this.backend,
    this.services = dentalServices,
    DateTime Function()? clock,
  }) : clock = clock ?? DateTime.now;

  static const int bookingWindowDays = 14;

  final ClinicBackend backend;

  /// The clinic's treatments; the first is used for "next available".
  final List<DentalService> services;

  // Injectable so tests can fix "today".
  final DateTime Function() clock;
  List<Appointment> _appointments = [];
  Patient? _patient;
  DateTime? _nextAvailable;
  final Map<(String, DateTime), List<SlotGroupView>> _slots = {};
  final Set<String> _loadingSlots = {};

  Patient? get patient => _patient;

  List<Appointment> get appointments => List.unmodifiable(_appointments);

  DateTime get today => dateOnly(clock());

  bool get requiresOtp => backend.requiresOtp;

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

  Future<OtpChallenge> requestOtp(String phone) => backend.requestOtp(phone);

  Future<void> verifyOtp(String phone, String otp) =>
      backend.verifyOtp(phone, otp);

  /// Creates the patient's profile at this clinic and loads their bookings.
  Future<void> register(Patient patient) async {
    await backend.register(patient);
    _patient = patient;
    await _refresh();
  }

  /// Slots for [service] on [day], or null until [loadSlots] has fetched them.
  List<SlotGroupView>? slotsFor(DentalService service, DateTime day) =>
      _slots[(service.code, dateOnly(day))];

  bool isLoadingSlots(DentalService service) =>
      _loadingSlots.contains(service.code);

  /// Fetches [service]'s slots for every day in the booking window.
  Future<void> loadSlots(DentalService service) async {
    if (!_loadingSlots.add(service.code)) {
      return;
    }
    notifyListeners();
    try {
      final days = bookingDays;
      final results = await Future.wait([
        for (final day in days) backend.slots(service, day),
      ]);
      for (var i = 0; i < days.length; i++) {
        _slots[(service.code, days[i])] = results[i];
      }
    } finally {
      _loadingSlots.remove(service.code);
      notifyListeners();
    }
  }

  /// Whether [day] has a free slot for [service]; open days count as free
  /// until their slots are loaded.
  bool hasFreeSlot(DentalService service, DateTime day) {
    final groups = slotsFor(service, day);
    if (groups == null) {
      return isOpen(day);
    }
    return groups.any((g) => g.slots.any((s) => !s.booked));
  }

  /// The earliest free consultation slot, shown on the home screen.
  DateTime? get nextAvailable => _nextAvailable;

  Future<void> _refreshNextAvailable() async {
    final consultation = services.first;
    _nextAvailable = null;
    for (final day in bookingDays) {
      if (!isOpen(day)) {
        continue;
      }
      final groups = await backend.slots(consultation, day);
      _slots[(consultation.code, day)] = groups;
      for (final group in groups) {
        for (final slot in group.slots) {
          if (!slot.booked) {
            _nextAvailable = slot.dateTime;
            return;
          }
        }
      }
    }
  }

  Future<Appointment> book({
    required DentalService service,
    required VisitType visitType,
    required SlotOption slot,
    String? concern,
  }) async {
    try {
      return await backend.book(
        service: service,
        visitType: visitType,
        slot: slot,
        concern: concern,
      );
    } finally {
      await _refreshAfterChange();
    }
  }

  /// Moves [old] to [slot]. A changed service, visit type or concern is booked
  /// anew and the old booking cancelled.
  Future<Appointment> reschedule(
    Appointment old, {
    required DentalService service,
    required VisitType visitType,
    required SlotOption slot,
    String? concern,
  }) async {
    try {
      if (service.code == old.service.code &&
          visitType == old.visitType &&
          (concern == null || concern == old.concern)) {
        return await backend.reschedule(old, slot);
      }
      final appointment = await backend.book(
        service: service,
        visitType: visitType,
        slot: slot,
        concern: concern,
      );
      try {
        await backend.cancel(old);
      } catch (_) {
        await backend.cancel(appointment);
        rethrow;
      }
      return appointment;
    } finally {
      await _refreshAfterChange();
    }
  }

  Future<void> cancel(String bookingId) async {
    final appointment = appointmentById(bookingId);
    if (appointment == null) {
      return;
    }
    try {
      await backend.cancel(appointment);
    } finally {
      await _refreshAfterChange();
    }
  }

  /// Reloads bookings from the backend (e.g. pull-to-refresh or app resume).
  Future<void> refreshBookings() async {
    try {
      _appointments = await backend.fetchAppointments();
      notifyListeners();
    } on ClinicApiException {
      // Keep the previously loaded list if a background refresh fails.
    }
  }

  /// A refresh failure must not turn an already-saved change into an error.
  Future<void> _refreshAfterChange() async {
    try {
      await _refresh();
    } on ClinicApiException {
      notifyListeners();
    }
  }

  /// Reloads bookings and slots after anything that changes them.
  Future<void> _refresh() async {
    _appointments = await backend.fetchAppointments();
    _slots.clear();
    try {
      await _refreshNextAvailable();
    } on ClinicApiException {
      _nextAvailable = null;
    }
    notifyListeners();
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
