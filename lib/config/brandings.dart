import 'package:material_ui/material_ui.dart';

import 'doctor_branding.dart';

/// All doctor brandings shipped from this codebase.
abstract final class DoctorBrandings {
  /// Default branding, used by `lib/main.dart` and as the fallback.
  static const carewell = DoctorBranding(
    tenantId: 'carewell',
    clinicName: 'CareWell Clinic',
    tagline: 'Care that fits your schedule',
    address: '2nd Floor, Lakeview Plaza, MG Road, Bengaluru 560001',
    primaryColor: Color(0xFF0E7C86),
    primaryDarkColor: Color(0xFF075961),
    accentColor: Color(0xFFFF8A65),
    mintColor: Color(0xFFE2F3F1),
  );

  static const drSharma = DoctorBranding(
    tenantId: 'dr-sharma',
    clinicName: 'Sharma Dental Care',
    tagline: 'Gentle dentistry for the whole family',
    address: '14 Residency Road, Ashok Nagar, Bengaluru 560025',
    primaryColor: Color(0xFF1565C0),
    primaryDarkColor: Color(0xFF0D47A1),
    accentColor: Color(0xFFFFA726),
    mintColor: Color(0xFFE3EFFB),
  );

  static const drPatel = DoctorBranding(
    tenantId: 'dr-patel',
    clinicName: 'Patel Smile Studio',
    tagline: 'Confident smiles, crafted with care',
    address: '3rd Floor, Orion Arcade, Indiranagar, Bengaluru 560038',
    primaryColor: Color(0xFF6A3FB5),
    primaryDarkColor: Color(0xFF4A2885),
    accentColor: Color(0xFFFF7043),
    mintColor: Color(0xFFEFE8F8),
  );

  static const all = [carewell, drSharma, drPatel];
}
