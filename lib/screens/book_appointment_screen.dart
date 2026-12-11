import 'package:material_ui/material_ui.dart';

import '../models/appointment.dart';
import '../models/doctor.dart';
import '../models/patient.dart';
import 'appointment_screen.dart';

// Second screen: the registered patient picks a doctor, a day and a time slot.
class BookAppointmentScreen extends StatefulWidget {
  const BookAppointmentScreen({
    super.key,
    required this.patient,
    this.clock = DateTime.now,
  });

  final Patient patient;

  // Injectable so tests can fix "today".
  final DateTime Function() clock;

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  // The clinic is open 9:00–13:00 and 14:00–17:00 in 30-minute slots.
  static const List<TimeOfDay> _timeSlots = [
    TimeOfDay(hour: 9, minute: 0),
    TimeOfDay(hour: 9, minute: 30),
    TimeOfDay(hour: 10, minute: 0),
    TimeOfDay(hour: 10, minute: 30),
    TimeOfDay(hour: 11, minute: 0),
    TimeOfDay(hour: 11, minute: 30),
    TimeOfDay(hour: 12, minute: 0),
    TimeOfDay(hour: 12, minute: 30),
    TimeOfDay(hour: 14, minute: 0),
    TimeOfDay(hour: 14, minute: 30),
    TimeOfDay(hour: 15, minute: 0),
    TimeOfDay(hour: 15, minute: 30),
    TimeOfDay(hour: 16, minute: 0),
    TimeOfDay(hour: 16, minute: 30),
  ];
  static const int _bookingWindowDays = 30;

  final _formKey = GlobalKey<FormState>();
  final _reasonController = TextEditingController();
  Doctor? _doctor;
  DateTime? _date;
  TimeOfDay? _time;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  DateTime get _today {
    final now = widget.clock();
    return DateTime(now.year, now.month, now.day);
  }

  // Appointments start tomorrow; the clinic is closed on Sundays.
  bool _isBookable(DateTime day) => day.weekday != DateTime.sunday;

  // Calendar-day arithmetic; adding a 24h Duration drifts across DST changes.
  DateTime _addDays(DateTime day, int days) =>
      DateTime(day.year, day.month, day.day + days);

  DateTime get _firstBookableDay {
    var day = _addDays(_today, 1);
    while (!_isBookable(day)) {
      day = _addDays(day, 1);
    }
    return day;
  }

  Future<void> _pickDate(FormFieldState<DateTime> field) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? _firstBookableDay,
      firstDate: _firstBookableDay,
      lastDate: _addDays(_today, _bookingWindowDays),
      selectableDayPredicate: _isBookable,
      helpText: 'Select appointment date',
    );
    if (picked != null) {
      setState(() => _date = picked);
      field.didChange(picked);
    }
  }

  void _book() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final reason = _reasonController.text.trim();
    final appointment = Appointment(
      patient: widget.patient,
      doctor: _doctor!,
      dateTime: DateTime(
        _date!.year,
        _date!.month,
        _date!.day,
        _time!.hour,
        _time!.minute,
      ),
      reason: reason.isEmpty ? null : reason,
    );
    // Replace this screen so the back button can't resubmit the booking.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => AppointmentScreen(appointment: appointment),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Appointment'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Hello ${widget.patient.name}, choose your appointment',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 24),
                  DropdownButtonFormField<Doctor>(
                    initialValue: _doctor,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'Doctor',
                      prefixIcon: Icon(Icons.medical_services),
                      border: OutlineInputBorder(),
                    ),
                    items: clinicDoctors
                        .map(
                          (doctor) => DropdownMenuItem(
                            value: doctor,
                            child: Text(
                              '${doctor.name} — ${doctor.specialty}',
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        )
                        .toList(),
                    onChanged: (value) => setState(() => _doctor = value),
                    validator: (value) =>
                        value == null ? 'Please choose a doctor' : null,
                  ),
                  const SizedBox(height: 16),
                  FormField<DateTime>(
                    initialValue: _date,
                    validator: (value) =>
                        value == null ? 'Please choose a date' : null,
                    builder: (field) => InkWell(
                      onTap: () => _pickDate(field),
                      child: InputDecorator(
                        decoration: InputDecoration(
                          labelText: 'Date',
                          prefixIcon: const Icon(Icons.calendar_today),
                          border: const OutlineInputBorder(),
                          errorText: field.errorText,
                        ),
                        isEmpty: _date == null,
                        child: Text(
                          _date == null
                              ? ''
                              : localizations.formatFullDate(_date!),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  FormField<TimeOfDay>(
                    initialValue: _time,
                    validator: (value) =>
                        value == null ? 'Please choose a time slot' : null,
                    builder: (field) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Time slot',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _timeSlots
                              .map(
                                (slot) => ChoiceChip(
                                  label:
                                      Text(localizations.formatTimeOfDay(slot)),
                                  selected: _time == slot,
                                  onSelected: (_) {
                                    setState(() => _time = slot);
                                    field.didChange(slot);
                                  },
                                ),
                              )
                              .toList(),
                        ),
                        if (field.hasError)
                          Padding(
                            padding: const EdgeInsets.only(top: 8, left: 12),
                            child: Text(
                              field.errorText!,
                              style: TextStyle(
                                color: colorScheme.error,
                                fontSize: 12,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _reasonController,
                    decoration: const InputDecoration(
                      labelText: 'Reason for visit (optional)',
                      prefixIcon: Icon(Icons.notes),
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _book,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Book Appointment'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
