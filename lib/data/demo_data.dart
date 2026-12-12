import 'package:material_ui/material_ui.dart';

import '../models/doctor.dart';

// Everything in this file is fictional demo data.

const clinicName = 'CareWell Clinic';
const clinicTagline = 'Care that fits your schedule';
const clinicAddress = '2nd Floor, Lakeview Plaza, MG Road, Bengaluru 560001';

const demoDoctors = [
  Doctor(
    id: 1,
    name: 'Dr. Meera Iyer',
    specialty: Specialty.general,
    experienceYears: 12,
    rating: 4.9,
    reviewCount: 312,
    fee: 500,
    bio: 'Family physician focused on preventive care, lifestyle disease '
        'management and annual health check-ups for all ages.',
  ),
  Doctor(
    id: 2,
    name: 'Dr. Arjun Kapoor',
    specialty: Specialty.cardiology,
    experienceYears: 18,
    rating: 4.8,
    reviewCount: 428,
    fee: 1200,
    bio: 'Interventional cardiologist with expertise in heart failure, '
        'hypertension and cardiac rehabilitation.',
  ),
  Doctor(
    id: 3,
    name: 'Dr. Sana Qureshi',
    specialty: Specialty.pediatrics,
    experienceYears: 9,
    rating: 4.9,
    reviewCount: 265,
    fee: 700,
    bio: 'Gentle, child-friendly pediatrician covering newborn care, '
        'vaccinations, nutrition and developmental milestones.',
  ),
  Doctor(
    id: 4,
    name: 'Dr. Kabir Malhotra',
    specialty: Specialty.dermatology,
    experienceYears: 11,
    rating: 4.7,
    reviewCount: 198,
    fee: 900,
    bio: 'Dermatologist treating acne, eczema, hair loss and skin allergies, '
        'with a focus on evidence-based, minimal-intervention care.',
  ),
  Doctor(
    id: 5,
    name: 'Dr. Nisha Menon',
    specialty: Specialty.orthopedics,
    experienceYears: 15,
    rating: 4.8,
    reviewCount: 241,
    fee: 1000,
    bio: 'Orthopedic surgeon specialising in sports injuries, joint pain '
        'and minimally invasive knee and shoulder procedures.',
  ),
  Doctor(
    id: 6,
    name: 'Dr. Rohit Bansal',
    specialty: Specialty.ent,
    experienceYears: 10,
    rating: 4.6,
    reviewCount: 154,
    fee: 800,
    bio: 'ENT specialist for sinus problems, hearing loss, allergies and '
        'voice disorders in adults and children.',
  ),
  Doctor(
    id: 7,
    name: 'Dr. Priya Nair',
    specialty: Specialty.general,
    experienceYears: 7,
    rating: 4.7,
    reviewCount: 176,
    fee: 450,
    bio: 'General physician handling fevers, infections, diabetes follow-ups '
        "and women's health consultations.",
  ),
  Doctor(
    id: 8,
    name: 'Dr. Vivek Rao',
    specialty: Specialty.cardiology,
    experienceYears: 22,
    rating: 4.9,
    reviewCount: 503,
    fee: 1500,
    bio: 'Senior cardiologist known for echocardiography, arrhythmia '
        'management and second-opinion consultations.',
  ),
];

class SlotGroup {
  const SlotGroup(this.label, this.icon, this.slots);

  final String label;
  final IconData icon;
  final List<TimeOfDay> slots;
}

const slotGroups = [
  SlotGroup('Morning', Icons.wb_twilight_rounded, [
    TimeOfDay(hour: 9, minute: 0),
    TimeOfDay(hour: 9, minute: 30),
    TimeOfDay(hour: 10, minute: 0),
    TimeOfDay(hour: 10, minute: 30),
    TimeOfDay(hour: 11, minute: 0),
    TimeOfDay(hour: 11, minute: 30),
  ]),
  SlotGroup('Afternoon', Icons.wb_sunny_outlined, [
    TimeOfDay(hour: 12, minute: 0),
    TimeOfDay(hour: 12, minute: 30),
    TimeOfDay(hour: 14, minute: 0),
    TimeOfDay(hour: 14, minute: 30),
    TimeOfDay(hour: 15, minute: 0),
    TimeOfDay(hour: 15, minute: 30),
  ]),
  SlotGroup('Evening', Icons.nights_stay_outlined, [
    TimeOfDay(hour: 17, minute: 0),
    TimeOfDay(hour: 17, minute: 30),
    TimeOfDay(hour: 18, minute: 0),
    TimeOfDay(hour: 18, minute: 30),
    TimeOfDay(hour: 19, minute: 0),
    TimeOfDay(hour: 19, minute: 30),
  ]),
];

/// Deterministically marks roughly a quarter of slots as already booked so the
/// schedule looks realistic in a demo.
bool isDemoSlotBooked(Doctor doctor, DateTime day, TimeOfDay slot) {
  final seed = doctor.id * 7 +
      day.day * 3 +
      day.month +
      slot.hour * 5 +
      slot.minute ~/ 30;
  return seed % 4 == 0;
}

// Pre-filled values for the "Fill demo data" button.
const demoPatientName = 'Rohan Verma';
const demoPatientPhone = '+91 98765 43210';
const demoPatientEmail = 'rohan.v@example.com';
final demoPatientDateOfBirth = DateTime(1990, 6, 15);
const demoPatientGender = 'Male';
const demoPatientPassword = 'Demo@1234';
