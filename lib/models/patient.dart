import '../utils/formatters.dart';

class Patient {
  const Patient({
    required this.name,
    required this.phone,
    required this.email,
    required this.dateOfBirth,
    required this.gender,
  });

  final String name;
  final String phone;
  final String email;
  final DateTime dateOfBirth;
  final String gender;

  String get firstName => name.trim().split(RegExp(r'\s+')).first;

  String get initials => initialsOf(name);
}
