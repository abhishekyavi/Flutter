import 'package:material_ui/material_ui.dart';

import '../data/clinic_backend.dart';
import '../models/appointment.dart';
import '../state/clinic_store.dart';
import '../theme/app_theme.dart';
import '../widgets/booking_ticket.dart';
import '../widgets/fade_slide_route.dart';
import '../widgets/responsive_center.dart';
import 'booking_screen.dart';

// Full details of one booking, with cancel and reschedule for upcoming visits.
class BookingDetailScreen extends StatelessWidget {
  const BookingDetailScreen({super.key, required this.bookingId});

  final String bookingId;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _cancel(BuildContext context, ClinicStore store) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cancel this booking?'),
        content: const Text(
          'Your time slot will be released for other patients.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep booking'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.secondary),
            child: const Text('Yes, cancel'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      try {
        await store.cancel(bookingId);
        if (context.mounted) {
          _showMessage(context, 'Booking $bookingId cancelled.');
        }
      } on ClinicApiException catch (e) {
        if (context.mounted) {
          _showMessage(context, e.message);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final store = ClinicScope.of(context);
    final appointment = store.appointmentById(bookingId)!;
    final upcoming = store.upcomingAppointments
        .any((a) => a.bookingId == appointment.bookingId);

    return Scaffold(
      appBar: AppBar(title: const Text('Booking details')),
      body: SafeArea(
        top: false,
        child: ResponsiveCenter(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                BookingTicket(appointment: appointment, showBookingId: true),
                const SizedBox(height: AppSpacing.md),
                if (upcoming) ...[
                  const BeforeVisitTips(),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _showMessage(
                            context,
                            'Add to Calendar is not available in this demo.',
                          ),
                          icon: const Icon(
                            Icons.event_available_outlined,
                            size: 18,
                          ),
                          label: const FittedBox(
                            child: Text('Add to Calendar'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _showMessage(
                            context,
                            'Get Directions is not available in this demo.',
                          ),
                          icon: const Icon(Icons.directions_outlined, size: 18),
                          label: const FittedBox(
                            child: Text('Get Directions'),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _cancel(context, store),
                          style: OutlinedButton.styleFrom(
                            foregroundColor:
                                Theme.of(context).colorScheme.secondary,
                            side: BorderSide(
                              color: Theme.of(context)
                                  .colorScheme
                                  .secondary
                                  .withValues(alpha: 0.5),
                            ),
                          ),
                          icon: const Icon(Icons.event_busy_outlined, size: 18),
                          label: const FittedBox(
                            child: Text('Cancel booking'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => Navigator.of(context).push(
                            fadeSlideRoute(
                              BookingScreen(
                                service: appointment.service,
                                reschedule: appointment,
                              ),
                            ),
                          ),
                          icon: const Icon(Icons.edit_calendar_outlined,
                              size: 18),
                          label: const FittedBox(child: Text('Reschedule')),
                        ),
                      ),
                    ],
                  ),
                ] else
                  _PastNote(status: appointment.status),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PastNote extends StatelessWidget {
  const _PastNote({required this.status});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (icon, text) = switch (status) {
      BookingStatus.cancelled => (
          Icons.event_busy_outlined,
          'This booking was cancelled. You can book a new visit '
              'from the Home screen.',
        ),
      BookingStatus.missed => (
          Icons.person_off_outlined,
          'This appointment was missed. You can book a new visit '
              'from the Home screen.',
        ),
      _ => (
          Icons.task_alt_rounded,
          'Visit completed. Your next check-up is due about '
              '6 months after this visit.',
        ),
    };
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          Icon(icon, color: colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
