import 'package:material_ui/material_ui.dart';

/// Per-doctor (tenant) branding: one entry per flavor of the app.
@immutable
class DoctorBranding {
  const DoctorBranding({
    required this.tenantId,
    required this.clinicName,
    required this.tagline,
    required this.address,
    required this.primaryColor,
    required this.primaryDarkColor,
    required this.accentColor,
    required this.mintColor,
  });

  final String tenantId;
  final String clinicName;
  final String tagline;
  final String address;
  final Color primaryColor;
  final Color primaryDarkColor;
  final Color accentColor;

  /// Light tint of [primaryColor] used for highlight backgrounds.
  final Color mintColor;

  /// A brighter shade of [primaryColor] for the start of hero gradients.
  Color get primaryLightColor {
    final hsl = HSLColor.fromColor(primaryColor);
    return hsl.withLightness((hsl.lightness + 0.08).clamp(0.0, 1.0)).toColor();
  }
}
