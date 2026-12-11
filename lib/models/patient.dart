class Patient {
  const Patient({
    required this.name,
    required this.age,
    required this.gender,
    required this.phone,
    this.email,
  });

  final String name;
  final int age;
  final String gender;
  final String phone;
  final String? email;
}
