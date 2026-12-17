import 'package:material_ui/material_ui.dart';

import '../data/demo_data.dart';
import '../models/dental_service.dart';
import '../models/doctor.dart';

/// Per-dentist (tenant) branding: one entry per flavor of the patient app.
@immutable
class DentistBranding {
  const DentistBranding({
    required this.tenantId,
    required this.clinicName,
    required this.clinicShortName,
    required this.tagline,
    required this.address,
    required this.clinicHours,
    required this.bookingIdPrefix,
    required this.dentist,
    required this.testimonials,
    required this.primaryColor,
    required this.primaryDarkColor,
    required this.primaryLightColor,
    required this.accentColor,
    required this.mintColor,
    this.services = dentalServices,
    this.logoAsset,
  });

  final String tenantId;
  final String clinicName;
  final String clinicShortName;
  final String tagline;
  final String address;

  /// Opening hours as (days, hours) rows, e.g. ('Mon – Sat', '9 AM – 8 PM').
  /// Bookable slots come from the shared `slotGroups` (9:00 AM – 7:30 PM),
  /// so open days should cover that range.
  final List<(String, String)> clinicHours;

  /// Booking IDs look like `<prefix>-1234`.
  final String bookingIdPrefix;

  /// The practice's single dentist.
  final Doctor dentist;

  /// Hidden on the profile when empty.
  final List<({String name, String text})> testimonials;

  /// Treatments offered; codes must match the clinic's services on the
  /// backend. The first one is used for "next available".
  final List<DentalService> services;

  /// Wide clinic logo under `assets/`, shown on the welcome screen instead of
  /// the tooth mark and clinic name.
  final String? logoAsset;

  final Color primaryColor;
  final Color primaryDarkColor;
  final Color primaryLightColor;
  final Color accentColor;

  /// Light tint of [primaryColor] used for highlight backgrounds.
  final Color mintColor;

  LinearGradient get heroGradient => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [primaryLightColor, primaryColor, primaryDarkColor],
      );
}
