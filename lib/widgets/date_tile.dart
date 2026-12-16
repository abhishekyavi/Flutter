import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../utils/formatters.dart';

/// One day in the booking date strip; closed or fully booked days are disabled.
class DateTile extends StatelessWidget {
  const DateTile({
    super.key,
    required this.date,
    required this.selected,
    required this.closed,
    required this.enabled,
    required this.onTap,
  });

  final DateTime date;
  final bool selected;
  final bool closed;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final foreground = selected
        ? Colors.white
        : enabled
            ? AppColors.textPrimary
            : AppColors.textSecondary.withValues(alpha: 0.5);
    return Semantics(
      button: true,
      selected: selected,
      enabled: enabled,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: 62,
        decoration: BoxDecoration(
          color: selected
              ? colorScheme.primary
              : enabled
                  ? Colors.white
                  : AppColors.disabled,
          borderRadius: BorderRadius.circular(AppRadius.md),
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
            onTap: enabled ? onTap : null,
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  weekdayShort(date),
                  style: TextStyle(color: foreground, fontSize: 12),
                ),
                const SizedBox(height: 2),
                Text(
                  '${date.day}',
                  style: TextStyle(
                    color: foreground,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  closed ? 'Closed' : monthShort(date),
                  style: TextStyle(color: foreground, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
