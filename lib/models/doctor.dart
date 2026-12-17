import '../utils/formatters.dart';

class Doctor {
  const Doctor({
    required this.name,
    required this.credentials,
    required this.specialty,
    required this.experienceYears,
    this.rating,
    this.reviewCount,
    this.patientsTreated,
    required this.bio,
    required this.qualifications,
    required this.languages,
    this.photoAsset,
  });

  final String name;

  /// e.g. "BDS, MDS (Prosthodontics)".
  final String credentials;
  final String specialty;
  final int experienceYears;

  /// Rating, review count and patients treated are hidden when null, so a
  /// real practice is never shown made-up numbers.
  final double? rating;
  final int? reviewCount;
  final String? patientsTreated;
  final String bio;
  final List<String> qualifications;
  final List<String> languages;

  /// Profile photo under `assets/`; initials are shown when null.
  final String? photoAsset;

  String get initials => initialsOf(name);
}
