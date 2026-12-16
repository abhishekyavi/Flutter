import 'package:material_ui/material_ui.dart';

import '../config/branding_scope.dart';
import '../data/demo_data.dart';
import '../models/doctor.dart';
import '../state/clinic_store.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/fade_slide_route.dart';
import '../widgets/initials_avatar.dart';
import '../widgets/primary_button.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';
import '../widgets/slot_chip.dart';
import 'confirmation_screen.dart';

// Booking view for one doctor: profile, date strip, time slots and reason.
class DoctorDetailScreen extends StatefulWidget {
  const DoctorDetailScreen({super.key, required this.doctor});

  final Doctor doctor;

  @override
  State<DoctorDetailScreen> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends State<DoctorDetailScreen> {
  final _reasonController = TextEditingController();
  DateTime? _day;
  TimeOfDay? _slot;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_day == null) {
      final store = ClinicScope.of(context);
      final days = store.bookingDays;
      _day = days.firstWhere(
        (day) => store.hasFreeSlot(widget.doctor, day),
        orElse: () => days.firstWhere(store.isOpen),
      );
    }
  }

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  void _selectDay(DateTime day) {
    setState(() {
      _day = day;
      _slot = null;
    });
  }

  void _confirm() {
    final reason = _reasonController.text.trim();
    final appointment = ClinicScope.of(context).book(
      doctor: widget.doctor,
      day: _day!,
      slot: _slot!,
      reason: reason.isEmpty ? null : reason,
    );
    // Replace this page so going back can't submit the same booking twice.
    Navigator.of(context).pushReplacement(
      fadeSlideRoute(ConfirmationScreen(appointment: appointment)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final store = ClinicScope.of(context);
    final doctor = widget.doctor;
    final textTheme = Theme.of(context).textTheme;
    final localizations = MaterialLocalizations.of(context);
    final day = _day!;

    return Scaffold(
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ProfileHeader(doctor: doctor),
            ResponsiveCenter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SectionHeader(title: 'About'),
                    Text(doctor.bio, style: textTheme.bodyMedium),
                    SectionHeader(
                      title: 'Select date',
                      trailing: monthYear(day),
                    ),
                    SizedBox(
                      height: 86,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        clipBehavior: Clip.none,
                        itemCount: store.bookingDays.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final date = store.bookingDays[index];
                          return _DateTile(
                            date: date,
                            selected: isSameDay(date, day),
                            closed: !store.isOpen(date),
                            enabled: store.hasFreeSlot(doctor, date),
                            onTap: () => _selectDay(date),
                          );
                        },
                      ),
                    ),
                    const SectionHeader(title: 'Select time'),
                    for (final group in slotGroups) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8, top: 4),
                        child: Row(
                          children: [
                            Icon(
                              group.icon,
                              size: 18,
                              color: AppColors.textSecondary,
                            ),
                            const SizedBox(width: 6),
                            Text(group.label, style: textTheme.labelLarge),
                          ],
                        ),
                      ),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          const spacing = 8.0;
                          final width =
                              (constraints.maxWidth - spacing * 2) / 3;
                          return Wrap(
                            spacing: spacing,
                            runSpacing: spacing,
                            children: [
                              for (final slot in group.slots)
                                SizedBox(
                                  width: width,
                                  child: SlotChip(
                                    label: localizations.formatTimeOfDay(slot),
                                    selected: _slot == slot,
                                    booked: !store.isOpen(day) ||
                                        store.isSlotTaken(doctor, day, slot),
                                    onTap: () => setState(() => _slot = slot),
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                    ],
                    const SectionHeader(title: 'Reason for visit'),
                    TextField(
                      controller: _reasonController,
                      maxLines: 3,
                      minLines: 2,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: const InputDecoration(
                        hintText:
                            'e.g. Follow-up, fever, skin allergy (optional)',
                        fillColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _BookingBar(
        summary: _slot == null
            ? null
            : '${formatDate(day)} • ${localizations.formatTimeOfDay(_slot!)}',
        onConfirm: _slot == null ? null : _confirm,
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.doctor});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.paddingOf(context).top;
    final branding = BrandingScope.of(context);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            branding.primaryLightColor,
            branding.primaryColor,
            branding.primaryDarkColor,
          ],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      padding: EdgeInsets.fromLTRB(8, topPadding + 4, 8, 24),
      child: ResponsiveCenter(
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  tooltip: 'Back',
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                  color: Colors.white,
                ),
                const Expanded(
                  child: Text(
                    'Doctor profile',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Save doctor',
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border_rounded),
                  color: Colors.white,
                ),
              ],
            ),
            const SizedBox(height: 8),
            DoctorAvatar(
              doctor: doctor,
              size: 96,
              hero: true,
              borderColor: Colors.white,
            ),
            const SizedBox(height: 12),
            Text(
              doctor.name,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              doctor.specialty.title,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  _Stat(
                    icon: Icons.workspace_premium_outlined,
                    value: '${doctor.experienceYears} yrs',
                    label: 'Experience',
                  ),
                  const SizedBox(width: 10),
                  _Stat(
                    icon: Icons.star_rounded,
                    value: '${doctor.rating}',
                    label: '${doctor.reviewCount} reviews',
                  ),
                  const SizedBox(width: 10),
                  _Stat(
                    icon: Icons.payments_outlined,
                    value: formatFee(doctor.fee),
                    label: 'Consultation',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.icon, required this.value, required this.label});

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 20),
            const SizedBox(height: 4),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile({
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
    final primary = Theme.of(context).colorScheme.primary;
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
              ? primary
              : enabled
                  ? Colors.white
                  : AppColors.disabled,
          borderRadius: BorderRadius.circular(AppRadius.md),
          border: Border.all(
            color: selected ? primary : AppColors.border,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: primary.withValues(alpha: 0.3),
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

class _BookingBar extends StatelessWidget {
  const _BookingBar({required this.summary, required this.onConfirm});

  final String? summary;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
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
                Row(
                  children: [
                    Icon(
                      Icons.event_rounded,
                      size: 18,
                      color: summary == null
                          ? AppColors.textSecondary
                          : Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        summary ?? 'Choose a time slot to continue',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: summary == null
                            ? textTheme.bodyMedium
                            : textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                PrimaryButton(
                  label: 'Confirm Booking',
                  icon: Icons.check_circle_outline_rounded,
                  onPressed: onConfirm,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
