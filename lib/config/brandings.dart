import 'package:material_ui/material_ui.dart';

import '../data/faciomax_services.dart';
import '../models/doctor.dart';
import 'dentist_branding.dart';

// brightSmile, drSharma and drPatel are fictional demo data. faciomax is a
// real clinic; its details come from the clinic.

/// All dentist brandings shipped from this codebase.
abstract final class DentistBrandings {
  /// Default branding, used by `lib/main.dart` and as the fallback.
  static const brightSmile = DentistBranding(
    tenantId: 'brightsmile',
    clinicName: 'BrightSmile Dental Care',
    clinicShortName: 'BrightSmile',
    tagline: 'Gentle, modern dental care',
    address: 'Shop 4, Palm Grove Arcade, Koregaon Park, Pune 411001',
    clinicHours: [
      ('Mon – Fri', '9:00 AM – 8:00 PM'),
      ('Saturday', '9:00 AM – 2:00 PM'),
      ('Sunday', 'Closed'),
    ],
    bookingIdPrefix: 'BS',
    dentist: Doctor(
      name: 'Dr. Ananya Kulkarni',
      credentials: 'BDS, MDS (Prosthodontics)',
      specialty: 'Dentist & Prosthodontist',
      experienceYears: 12,
      rating: 4.9,
      reviewCount: 486,
      patientsTreated: '8k+',
      bio: 'Dr. Ananya believes a dental visit should feel calm, not scary. '
          'She combines gentle, pain-aware techniques with modern digital '
          'dentistry, from routine check-ups to complete smile makeovers.',
      qualifications: [
        'BDS, Government Dental College, Mumbai',
        'MDS in Prosthodontics, Manipal University',
        'Certified in Clear Aligner Therapy',
      ],
      languages: ['English', 'Hindi', 'Marathi'],
    ),
    testimonials: [
      (
        name: 'Sneha P.',
        text: 'I used to dread dentists. Dr. Ananya explained every step and '
            'my root canal was completely painless!',
      ),
      (
        name: 'Arjun M.',
        text: 'Super clean clinic, on-time appointments and my whitening '
            'results are amazing.',
      ),
      (
        name: 'Kavya R.',
        text: 'My 6-year-old actually asks when the next visit is. That says '
            'it all.',
      ),
    ],
    primaryColor: Color(0xFF2B7DE9),
    primaryDarkColor: Color(0xFF1A56B8),
    primaryLightColor: Color(0xFF4FC3F7),
    accentColor: Color(0xFFFF7A59),
    mintColor: Color(0xFFE6F1FD),
  );

  static const drSharma = DentistBranding(
    tenantId: 'dr-sharma',
    clinicName: 'Sharma Dental Care',
    clinicShortName: 'Sharma Dental',
    tagline: 'Straight smiles for every age',
    address: '14 Residency Road, Ashok Nagar, Bengaluru 560025',
    clinicHours: [
      ('Mon – Sat', '9:00 AM – 8:00 PM'),
      ('Sunday', 'Closed'),
    ],
    bookingIdPrefix: 'SD',
    dentist: Doctor(
      name: 'Dr. Rohit Sharma',
      credentials: 'BDS, MDS (Orthodontics)',
      specialty: 'Dentist & Orthodontist',
      experienceYears: 15,
      rating: 4.8,
      reviewCount: 612,
      patientsTreated: '10k+',
      bio: 'Dr. Rohit has spent 15 years helping children and adults get '
          'straighter, healthier smiles with braces and clear aligners, '
          'always explaining each step before he starts.',
      qualifications: [
        'BDS, Bangalore Institute of Dental Sciences',
        'MDS in Orthodontics, Manipal University',
        'Invisalign Certified Provider',
      ],
      languages: ['English', 'Hindi', 'Kannada'],
    ),
    testimonials: [
      (
        name: 'Priya S.',
        text: 'Dr. Rohit planned my aligners so clearly. My smile is finally '
            'straight after 11 months!',
      ),
      (
        name: 'Karthik N.',
        text: 'My son was nervous about braces, but the team made every visit '
            'fun and quick.',
      ),
      (
        name: 'Fatima K.',
        text: 'Spotless clinic and they always run on time. Highly '
            'recommended.',
      ),
    ],
    primaryColor: Color(0xFF00897B),
    primaryDarkColor: Color(0xFF00695C),
    primaryLightColor: Color(0xFF4DB6AC),
    accentColor: Color(0xFFFFA726),
    mintColor: Color(0xFFE0F2F1),
  );

  static const drPatel = DentistBranding(
    tenantId: 'dr-patel',
    clinicName: 'Patel Smile Studio',
    clinicShortName: 'Smile Studio',
    tagline: 'Pain-free root canals and cosmetic care',
    address: '3rd Floor, Orion Arcade, CG Road, Ahmedabad 380009',
    clinicHours: [
      ('Mon – Sat', '9:00 AM – 8:30 PM'),
      ('Sunday', 'Closed'),
    ],
    bookingIdPrefix: 'PS',
    dentist: Doctor(
      name: 'Dr. Meera Patel',
      credentials: 'BDS, MDS (Endodontics)',
      specialty: 'Dentist & Endodontist',
      experienceYears: 9,
      rating: 4.9,
      reviewCount: 354,
      patientsTreated: '5k+',
      bio: 'Dr. Meera specialises in saving natural teeth. She uses rotary '
          'endodontics and digital X-rays so root canals feel like a routine '
          'filling, and loves designing natural-looking cosmetic smiles.',
      qualifications: [
        'BDS, Government Dental College, Ahmedabad',
        'MDS in Endodontics, Nair Hospital Dental College',
        'Fellowship in Aesthetic Dentistry',
      ],
      languages: ['English', 'Hindi', 'Gujarati'],
    ),
    testimonials: [
      (
        name: 'Hetal D.',
        text: 'I was scared of my root canal, but Dr. Meera finished it in '
            'one painless sitting.',
      ),
      (
        name: 'Rahul J.',
        text: 'Got veneers for my wedding and they look completely natural. '
            'Thank you, Smile Studio!',
      ),
      (
        name: 'Nisha T.',
        text: 'Evening slots after work are a lifesaver, and the staff are '
            'so warm.',
      ),
    ],
    primaryColor: Color(0xFF6A3FB5),
    primaryDarkColor: Color(0xFF4A2885),
    primaryLightColor: Color(0xFF9C7BD8),
    accentColor: Color(0xFFFF7043),
    mintColor: Color(0xFFEFE8F8),
  );

  /// FacioMax Dental-Facial Clinic & Research Centre, Madiwala, Bengaluru.
  /// Patients book a ₹500 consultation for every procedure. No ratings or
  /// testimonials are shown until the clinic provides real ones.
  static const faciomax = DentistBranding(
    tenantId: 'faciomax',
    clinicName: 'FacioMax Dental Clinic',
    clinicShortName: 'FacioMax',
    tagline: 'Dental-Facial Clinic & Research Centre',
    address: 'Madiwala, Bengaluru',
    clinicHours: [
      ('Mon – Sat', '9:00 AM – 8:00 PM'),
      ('Sunday', 'Closed'),
    ],
    bookingIdPrefix: 'FM',
    dentist: Doctor(
      name: 'Dr. Sunil Dutt',
      credentials: 'BDS, MDS (Oral & Maxillofacial Surgery)',
      specialty: 'Oral & Maxillofacial Surgeon & Implantologist',
      experienceYears: 25,
      bio: 'Dr. Sunil Dutt Christopher is an oral and maxillofacial surgeon '
          'and implantologist. He has been Professor and Head of Oral and '
          'Maxillofacial Surgery at several dental colleges, and Professor and '
          'Head of Implantology at the College of Dental Sciences, Davangere. '
          'At FacioMax he treats everything from single-tooth implants and '
          'smile makeovers to jaw surgery, facial fractures and oral cancer.',
      qualifications: [
        'Professor & HOD, Oral & Maxillofacial Surgery, Naqui Imam Dental '
            'College (2009 – 2012)',
        'Professor & HOD, Oral & Maxillofacial Surgery, Rungta Dental '
            'College, Bhilai',
        'Professor & HOD, Oral & Maxillofacial Surgery, Rama Dental College, '
            'Kanpur',
        'Professor & Head, Implantology, College of Dental Sciences, '
            'Davangere',
        'Professor & HOD, CODS Academy of Implantology and Research, '
            'Davangere',
      ],
      languages: ['English', 'Hindi', 'Kannada'],
      photoAsset: 'assets/brands/faciomax/dr_sunil.jpg',
    ),
    testimonials: [],
    services: faciomaxServices,
    logoAsset: 'assets/brands/faciomax/logo.png',
    // Teal and green from the FacioMax logo.
    primaryColor: Color(0xFF1F9E98),
    primaryDarkColor: Color(0xFF13706B),
    primaryLightColor: Color(0xFF5FCDC6),
    accentColor: Color(0xFF3F7D45),
    mintColor: Color(0xFFE2F4F3),
  );

  static const all = [brightSmile, drSharma, drPatel, faciomax];
}
