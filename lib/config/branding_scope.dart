import 'package:material_ui/material_ui.dart';

import 'brandings.dart';
import 'doctor_branding.dart';

/// Makes the active [DoctorBranding] available to the widget tree.
class BrandingScope extends InheritedWidget {
  const BrandingScope({
    super.key,
    required this.branding,
    required super.child,
  });

  final DoctorBranding branding;

  /// The active branding, or [DoctorBrandings.carewell] outside a scope.
  static DoctorBranding of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<BrandingScope>()?.branding ??
      DoctorBrandings.carewell;

  @override
  bool updateShouldNotify(BrandingScope oldWidget) =>
      branding != oldWidget.branding;
}
