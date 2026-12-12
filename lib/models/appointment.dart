import 'doctor.dart';
import 'patient.dart';

class Appointment {
  const Appointment({
    required this.bookingId,
    required this.patient,
    required this.doctor,
    required this.dateTime,
    this.reason,
  });

  final String bookingId;
  final Patient patient;
  final Doctor doctor;
  final DateTime dateTime;
  final String? reason;
}
