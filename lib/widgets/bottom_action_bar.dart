import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'primary_button.dart';
import 'responsive_center.dart';

/// A sticky bottom bar with an optional summary above a primary button.
class BottomActionBar extends StatelessWidget {
  const BottomActionBar({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.summary,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Widget? summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
        boxShadow: [
          BoxShadow(
            color: Color(0x140E2A3B),
            blurRadius: 24,
            offset: Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: ResponsiveCenter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (summary != null) ...[
                  summary!,
                  const SizedBox(height: 12),
                ],
                PrimaryButton(label: label, icon: icon, onPressed: onPressed),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
