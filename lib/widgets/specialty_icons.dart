import 'package:material_ui/material_ui.dart';

import '../models/doctor.dart';

IconData specialtyIcon(Specialty specialty) => switch (specialty) {
      Specialty.general => Icons.medical_services_outlined,
      Specialty.pediatrics => Icons.child_care_outlined,
      Specialty.cardiology => Icons.favorite_border_rounded,
      Specialty.dermatology => Icons.face_retouching_natural_outlined,
      Specialty.orthopedics => Icons.accessibility_new_rounded,
      Specialty.ent => Icons.hearing_outlined,
    };
