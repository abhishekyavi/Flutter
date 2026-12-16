import 'package:material_ui/material_ui.dart';

import 'brandings.dart';
import 'dentist_branding.dart';

/// Makes the active [DentistBranding] available to the widget tree.
class BrandingScope extends InheritedWidget {
  const BrandingScope({
    super.key,
    required this.branding,
    required super.child,
  });

  final DentistBranding branding;

  /// The active branding, or [DentistBrandings.brightSmile] outside a scope.
  static DentistBranding of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<BrandingScope>()?.branding ??
      DentistBrandings.brightSmile;

  @override
  bool updateShouldNotify(BrandingScope oldWidget) =>
      branding != oldWidget.branding;
}
