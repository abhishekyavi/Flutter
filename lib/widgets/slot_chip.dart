import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// A selectable appointment time; booked slots are shown but disabled.
class SlotChip extends StatelessWidget {
  const SlotChip({
    super.key,
    required this.label,
    required this.selected,
    required this.booked,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool booked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final background = booked
        ? AppColors.disabled
        : selected
            ? colorScheme.primary
            : Colors.white;
    final foreground = booked
        ? AppColors.textSecondary.withValues(alpha: 0.6)
        : selected
            ? Colors.white
            : AppColors.textPrimary;

    return Semantics(
      button: true,
      selected: selected,
      enabled: !booked,
      label: booked ? '$label, booked' : label,
      excludeSemantics: true,
      onTap: booked ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(AppRadius.sm),
          border: Border.all(
            color: selected ? colorScheme.primary : AppColors.border,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: booked ? null : onTap,
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Text(
                label,
                style: TextStyle(
                  color: foreground,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  decoration: booked ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
