import 'dental_service.dart';
import 'doctor.dart';
import 'patient.dart';

enum VisitType {
  firstVisit('First visit'),
  followUp('Follow-up');

  const VisitType(this.label);

  final String label;
}

class Appointment {
  const Appointment({
    required this.bookingId,
    required this.patient,
    required this.doctor,
    required this.service,
    required this.visitType,
    required this.dateTime,
    this.concern,
  });

  final String bookingId;
  final Patient patient;
  final Doctor doctor;
  final DentalService service;
  final VisitType visitType;
  final DateTime dateTime;
  final String? concern;
}
