import 'package:material_ui/material_ui.dart';

import '../config/branding_scope.dart';
import '../data/demo_data.dart';
import '../models/appointment.dart';
import '../models/doctor.dart';
import '../state/clinic_store.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/doctor_card.dart';
import '../widgets/fade_slide_route.dart';
import '../widgets/initials_avatar.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';
import '../widgets/specialty_icons.dart';
import 'doctor_detail_screen.dart';

// Screen 3: find a doctor by name or specialty, then open their booking page.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  Specialty? _specialty;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Doctor> get _filteredDoctors {
    final query = _searchController.text.trim().toLowerCase();
    return demoDoctors.where((doctor) {
      final matchesSpecialty =
          _specialty == null || doctor.specialty == _specialty;
      final matchesQuery = query.isEmpty ||
          doctor.name.toLowerCase().contains(query) ||
          doctor.specialty.label.toLowerCase().contains(query) ||
          doctor.specialty.title.toLowerCase().contains(query);
      return matchesSpecialty && matchesQuery;
    }).toList();
  }

  String _greeting(DateTime now) {
    if (now.hour < 12) {
      return 'Good morning';
    }
    if (now.hour < 17) {
      return 'Good afternoon';
    }
    return 'Good evening';
  }

  void _openDoctor(Doctor doctor) {
    Navigator.of(context).push(
      fadeSlideRoute(DoctorDetailScreen(doctor: doctor)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = ClinicScope.of(context);
    final patient = store.patient!;
    final textTheme = Theme.of(context).textTheme;
    final doctors = _filteredDoctors;
    final upcoming = store.nextAppointment;

    return Scaffold(
      body: SafeArea(
        child: ResponsiveCenter(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${_greeting(store.clock())},',
                            style: textTheme.bodyMedium,
                          ),
                          Text(
                            patient.firstName,
                            style: textTheme.headlineSmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: AppShadows.soft,
                      ),
                      child: IconButton(
                        tooltip: 'Notifications',
                        onPressed: () {},
                        icon: Badge(
                          smallSize: 8,
                          backgroundColor:
                              Theme.of(context).colorScheme.secondary,
                          child: const Icon(Icons.notifications_none_rounded),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    InitialsAvatar(
                      initials: patient.initials,
                      color: Theme.of(context).colorScheme.secondary,
                      size: 46,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Find the right doctor for you',
                  style: textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search doctor or specialty',
                    prefixIcon: const Icon(Icons.search_rounded),
                    fillColor: Colors.white,
                    suffixIcon: _searchController.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Clear search',
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () => setState(_searchController.clear),
                          ),
                  ),
                ),
                if (upcoming != null) ...[
                  const SizedBox(height: 20),
                  _UpcomingAppointmentCard(appointment: upcoming),
                ],
                const SectionHeader(title: 'Specialties'),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  clipBehavior: Clip.none,
                  child: Row(
                    children: [
                      _SpecialtyChip(
                        label: 'All',
                        icon: Icons.apps_rounded,
                        selected: _specialty == null,
                        onSelected: () => setState(() => _specialty = null),
                      ),
                      for (final specialty in Specialty.values)
                        _SpecialtyChip(
                          label: specialty.label,
                          icon: specialtyIcon(specialty),
                          selected: _specialty == specialty,
                          onSelected: () =>
                              setState(() => _specialty = specialty),
                        ),
                    ],
                  ),
                ),
                SectionHeader(
                  title: 'Available doctors',
                  trailing: '${doctors.length} found',
                ),
                if (doctors.isEmpty)
                  const _EmptyState()
                else
                  for (final doctor in doctors)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: DoctorCard(
                        doctor: doctor,
                        nextAvailable: store.nextAvailable(doctor),
                        today: store.today,
                        onTap: () => _openDoctor(doctor),
                      ),
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SpecialtyChip extends StatelessWidget {
  const _SpecialtyChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? Colors.white : AppColors.textPrimary;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        avatar: Icon(icon, size: 18, color: foreground),
        label: Text(label),
        labelStyle: TextStyle(
          color: foreground,
          fontWeight: FontWeight.w500,
        ),
        selected: selected,
        onSelected: (_) => onSelected(),
      ),
    );
  }
}

class _UpcomingAppointmentCard extends StatelessWidget {
  const _UpcomingAppointmentCard({required this.appointment});

  final Appointment appointment;

  @override
  Widget build(BuildContext context) {
    final doctor = appointment.doctor;
    final branding = BrandingScope.of(context);
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [branding.primaryColor, branding.primaryDarkColor],
        ),
        boxShadow: [
          BoxShadow(
            color: branding.primaryColor.withValues(alpha: 0.35),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              DoctorAvatar(
                doctor: doctor,
                size: 44,
                borderColor: Colors.white,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Upcoming appointment',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    Text(
                      doctor.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                appointment.bookingId,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today_rounded,
                  color: Colors.white,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    formatDate(appointment.dateTime),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ),
                const Icon(
                  Icons.access_time_rounded,
                  color: Colors.white,
                  size: 16,
                ),
                const SizedBox(width: 6),
                Text(
                  formatTime(context, appointment.dateTime),
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.person_search_rounded,
              size: 40,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 12),
          Text('No doctors found', style: textTheme.titleMedium),
          Text(
            'Try another name or specialty.',
            style: textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
