import 'package:material_ui/material_ui.dart';

import '../config/branding_scope.dart';
import '../models/appointment.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import 'booking_ticket.dart';
import 'service_icon.dart';

/// A booking in the My Bookings list; [highlight] marks the next visit.
class BookingCard extends StatelessWidget {
  const BookingCard({
    super.key,
    required this.appointment,
    required this.onTap,
    this.highlight,
  });

  final Appointment appointment;
  final VoidCallback onTap;

  /// e.g. "Next visit • Tomorrow"; null for a regular card.
  final String? highlight;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final service = appointment.service;
    final cancelled = appointment.status == BookingStatus.cancelled;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.soft,
      ),
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: highlight == null
              ? BorderSide.none
              : BorderSide(
                  color: Theme.of(context).colorScheme.primary, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (highlight != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                      gradient: BrandingScope.of(context).heroGradient),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.notifications_active_outlined,
                        size: 16,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          highlight!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        ServiceIcon(service: service, size: 48),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                service.name,
                                style: textTheme.titleMedium?.copyWith(
                                  decoration: cancelled
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              Text(
                                appointment.bookingId,
                                style: textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        StatusChip(status: appointment.status),
                      ],
                    ),
                    const Divider(height: 24),
                    Row(
                      children: [
                        Expanded(
                          flex: 3,
                          child: _Detail(
                            icon: Icons.calendar_today_rounded,
                            text: formatDate(appointment.dateTime),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: _Detail(
                            icon: Icons.access_time_rounded,
                            text: formatTime(context, appointment.dateTime),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${service.durationLabel} • '
                      '${service.feeLabel.toLowerCase()} • '
                      '${appointment.visitType.label}',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }
}
