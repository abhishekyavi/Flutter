import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../config/branding_scope.dart';
import '../data/demo_data.dart';
import '../models/appointment.dart';
import '../models/dental_service.dart';
import '../state/clinic_store.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/bottom_action_bar.dart';
import '../widgets/date_tile.dart';
import '../widgets/fade_slide_route.dart';
import '../widgets/initials_avatar.dart';
import '../widgets/responsive_center.dart';
import '../widgets/section_header.dart';
import '../widgets/service_icon.dart';
import '../widgets/slot_chip.dart';
import 'confirmation_screen.dart';

// Pick the service, visit type, date and time for an appointment.
class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key, required this.service, this.reschedule});

  final DentalService service;

  /// When set, confirming books the new slot and then cancels this booking.
  final Appointment? reschedule;

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  final _concernController = TextEditingController();
  late DentalService _service = widget.service;
  late VisitType _visitType =
      widget.reschedule?.visitType ?? VisitType.firstVisit;
  DateTime? _day;
  TimeOfDay? _slot;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_day == null) {
      final store = ClinicScope.of(context);
      final days = store.bookingDays;
      _day = days.firstWhere(
        store.hasFreeSlot,
        orElse: () => days.firstWhere(store.isOpen),
      );
    }
  }

  @override
  void dispose() {
    _concernController.dispose();
    super.dispose();
  }

  void _selectDay(DateTime day) {
    setState(() {
      _day = day;
      _slot = null;
    });
  }

  Future<void> _changeService() async {
    final picked = await showModalBottomSheet<DentalService>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) => _ServicePicker(selected: _service),
    );
    if (picked != null) {
      setState(() => _service = picked);
    }
  }

  void _confirm() {
    final concern = _concernController.text.trim();
    final store = ClinicScope.of(context);
    final appointment = store.book(
      service: _service,
      visitType: _visitType,
      day: _day!,
      slot: _slot!,
      concern: concern.isEmpty ? null : concern,
    );
    final old = widget.reschedule;
    if (old != null) {
      store.cancel(old.bookingId);
    }
    // Replace this page so going back can't submit the same booking twice.
    Navigator.of(context).pushReplacement(
      fadeSlideRoute(ConfirmationScreen(appointment: appointment)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dentist = BrandingScope.of(context).dentist;
    final store = ClinicScope.of(context);
    final textTheme = Theme.of(context).textTheme;
    final localizations = MaterialLocalizations.of(context);
    final day = _day!;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.reschedule == null ? 'Book appointment' : 'Reschedule',
        ),
      ),
      body: SafeArea(
        top: false,
        child: ResponsiveCenter(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: AppShadows.soft,
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ServiceIcon(service: _service, size: 48),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _service.name,
                                  style: textTheme.titleMedium,
                                ),
                                Text(
                                  '${_service.durationLabel} • from '
                                  '${formatFee(_service.price)}',
                                  style: textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: _changeService,
                            child: const Text('Change'),
                          ),
                        ],
                      ),
                      const Divider(height: 24),
                      Row(
                        children: [
                          DoctorAvatar(doctor: dentist, size: 36),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'with ${dentist.name}',
                              style: textTheme.bodyMedium?.copyWith(
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SectionHeader(title: 'Visit type'),
                SizedBox(
                  width: double.infinity,
                  child: SegmentedButton<VisitType>(
                    segments: [
                      for (final type in VisitType.values)
                        ButtonSegment(value: type, label: Text(type.label)),
                    ],
                    selected: {_visitType},
                    showSelectedIcon: false,
                    onSelectionChanged: (selection) =>
                        setState(() => _visitType = selection.first),
                  ),
                ),
                SectionHeader(title: 'Select date', trailing: monthYear(day)),
                SizedBox(
                  height: 104,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.only(top: 2, bottom: 16),
                    itemCount: store.bookingDays.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final date = store.bookingDays[index];
                      return DateTile(
                        date: date,
                        selected: isSameDay(date, day),
                        closed: !store.isOpen(date),
                        enabled: store.hasFreeSlot(date),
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
                          max(0.0, (constraints.maxWidth - spacing * 2) / 3);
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
                                    store.isSlotTaken(day, slot),
                                onTap: () => setState(() => _slot = slot),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                ],
                const SectionHeader(title: 'Describe your concern'),
                TextField(
                  controller: _concernController,
                  maxLines: 3,
                  minLines: 2,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: const InputDecoration(
                    hintText: 'e.g. tooth pain, sensitivity, bleeding gums '
                        '(optional)',
                    fillColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomActionBar(
        label: 'Confirm Booking',
        icon: Icons.check_circle_outline_rounded,
        onPressed: _slot == null ? null : _confirm,
        summary: Row(
          children: [
            Icon(
              Icons.event_rounded,
              size: 18,
              color: _slot == null
                  ? AppColors.textSecondary
                  : Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _slot == null
                  ? Text(
                      'Choose a time slot to continue',
                      style: textTheme.bodyMedium,
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _service.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall,
                        ),
                        Text(
                          '${formatDate(day)} • '
                          '${localizations.formatTimeOfDay(_slot!)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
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

class _ServicePicker extends StatelessWidget {
  const _ServicePicker({required this.selected});

  final DentalService selected;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.75,
      ),
      child: ResponsiveCenter(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text('Choose a service', style: textTheme.titleLarge),
            ),
            Flexible(
              child: ListView(
                shrinkWrap: true,
                padding: const EdgeInsets.only(bottom: 16),
                children: [
                  for (final service in dentalServices)
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      leading: ServiceIcon(service: service, size: 40),
                      title: Text(service.name, style: textTheme.titleSmall),
                      subtitle: Text(
                        '${service.durationLabel} • from '
                        '${formatFee(service.price)}',
                        style: textTheme.bodySmall,
                      ),
                      trailing: service.id == selected.id
                          ? Icon(
                              Icons.check_circle_rounded,
                              color: Theme.of(context).colorScheme.primary,
                            )
                          : null,
                      onTap: () => Navigator.of(context).pop(service),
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
