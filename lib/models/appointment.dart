import 'dental_service.dart';
import 'doctor.dart';
import 'patient.dart';

enum VisitType {
  firstVisit('First visit'),
  followUp('Follow-up');

  const VisitType(this.label);

  final String label;
}

enum BookingStatus {
  confirmed('Confirmed'),
  completed('Completed'),
  cancelled('Cancelled');

  const BookingStatus(this.label);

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
    this.status = BookingStatus.confirmed,
  });

  final String bookingId;
  final Patient patient;
  final Doctor doctor;
  final DentalService service;
  final VisitType visitType;
  final DateTime dateTime;
  final String? concern;
  final BookingStatus status;

  Appointment copyWith({BookingStatus? status}) => Appointment(
        bookingId: bookingId,
        patient: patient,
        doctor: doctor,
        service: service,
        visitType: visitType,
        dateTime: dateTime,
        concern: concern,
        status: status ?? this.status,
      );
}
