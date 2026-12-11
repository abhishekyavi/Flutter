import 'package:material_ui/material_ui.dart';

import '../models/appointment.dart';

// Third screen: confirms the booking and shows when the appointment is.
class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key, required this.appointment});

  final Appointment appointment;

  @override
  Widget build(BuildContext context) {
    final localizations = MaterialLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final patient = appointment.patient;
    final doctor = appointment.doctor;
    final dateTime = appointment.dateTime;
    final date = localizations.formatFullDate(dateTime);
    final time =
        localizations.formatTimeOfDay(TimeOfDay.fromDateTime(dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your Appointment'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Icon(Icons.check_circle, size: 64, color: colorScheme.primary),
              const SizedBox(height: 8),
              Text(
                'Appointment confirmed',
                style: textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Card(
                color: colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(date, style: textTheme.titleLarge),
                      const SizedBox(height: 4),
                      Text(
                        time,
                        style: textTheme.displaySmall?.copyWith(
                          color: colorScheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.medical_services),
                      title: const Text('Doctor'),
                      subtitle: Text('${doctor.name} — ${doctor.specialty}'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.person),
                      title: const Text('Patient'),
                      subtitle: Text(
                        '${patient.name}, ${patient.age}, ${patient.gender}',
                      ),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.phone),
                      title: const Text('Phone'),
                      subtitle: Text(patient.phone),
                    ),
                    if (patient.email != null) ...[
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.email),
                        title: const Text('Email'),
                        subtitle: Text(patient.email!),
                      ),
                    ],
                    if (appointment.reason != null) ...[
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.notes),
                        title: const Text('Reason for visit'),
                        subtitle: Text(appointment.reason!),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Please arrive 10 minutes early.',
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
