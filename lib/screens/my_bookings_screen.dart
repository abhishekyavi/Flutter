import 'package:material_ui/material_ui.dart';

import '../models/appointment.dart';
import '../state/clinic_store.dart';
import '../utils/formatters.dart';
import '../widgets/booking_card.dart';
import '../widgets/fade_slide_route.dart';
import '../widgets/primary_button.dart';
import '../widgets/responsive_center.dart';
import 'booking_detail_screen.dart';

enum _Tab { upcoming, past }

// All of the patient's bookings, split into Upcoming and Past.
class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen>
    with WidgetsBindingObserver {
  _Tab _tab = _Tab.upcoming;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && mounted) {
      ClinicScope.of(context).refreshBookings();
    }
  }

  void _open(Appointment appointment) {
    Navigator.of(context).push(
      fadeSlideRoute(BookingDetailScreen(bookingId: appointment.bookingId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = ClinicScope.of(context);
    final upcoming = store.upcomingAppointments;
    final past = store.pastAppointments;
    final bookings = _tab == _Tab.upcoming ? upcoming : past;

    return Scaffold(
      appBar: AppBar(title: const Text('My Bookings')),
      body: SafeArea(
        top: false,
        child: ResponsiveCenter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: SegmentedButton<_Tab>(
                  segments: [
                    ButtonSegment(
                      value: _Tab.upcoming,
                      label: Text('Upcoming (${upcoming.length})'),
                    ),
                    ButtonSegment(
                      value: _Tab.past,
                      label: Text('Past (${past.length})'),
                    ),
                  ],
                  selected: {_tab},
                  showSelectedIcon: false,
                  onSelectionChanged: (selection) =>
                      setState(() => _tab = selection.first),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: store.refreshBookings,
                  child: bookings.isEmpty
                      ? _EmptyState(upcoming: _tab == _Tab.upcoming)
                      : ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                          itemCount: bookings.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 14),
                          itemBuilder: (context, index) {
                            final appointment = bookings[index];
                            final isNext = _tab == _Tab.upcoming && index == 0;
                            return BookingCard(
                              appointment: appointment,
                              highlight: isNext
                                  ? 'Next visit • '
                                      '${relativeDay(store.today, appointment.dateTime)}'
                                  : null,
                              onTap: () => _open(appointment),
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.upcoming});

  final bool upcoming;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(32, 48, 32, 24),
      children: [
        Column(
          children: [
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              upcoming ? Icons.event_available_rounded : Icons.history_rounded,
              size: 56,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            upcoming ? 'No upcoming visits' : 'No past visits yet',
            style: textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            upcoming
                ? 'Book a check-up or treatment and it will show up here.'
                : 'Your completed, missed and cancelled visits will appear here.',
            style: textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: 'Book a Visit',
            icon: Icons.add_rounded,
            onPressed: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
          ),
        ],
        ),
      ],
    );
  }
}
