import '../utils/formatters.dart';

enum Specialty {
  general('General', 'General Physician'),
  pediatrics('Pediatrics', 'Pediatrician'),
  cardiology('Cardiology', 'Cardiologist'),
  dermatology('Dermatology', 'Dermatologist'),
  orthopedics('Orthopedics', 'Orthopedic Surgeon'),
  ent('ENT', 'ENT Specialist');

  const Specialty(this.label, this.title);

  /// Short name used for filter chips.
  final String label;

  /// Job title shown under a doctor's name.
  final String title;
}

class Doctor {
  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.experienceYears,
    required this.rating,
    required this.reviewCount,
    required this.fee,
    required this.bio,
  });

  final int id;
  final String name;
  final Specialty specialty;
  final int experienceYears;
  final double rating;
  final int reviewCount;

  /// Consultation fee in rupees.
  final int fee;
  final String bio;

  String get initials => initialsOf(name);
}
