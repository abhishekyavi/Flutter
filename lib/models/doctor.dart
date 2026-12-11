class Doctor {
  const Doctor({required this.name, required this.specialty});

  final String name;
  final String specialty;
}

// Sample doctors; replace with data from a backend when one exists.
const List<Doctor> clinicDoctors = [
  Doctor(name: 'Dr. Priya Sharma', specialty: 'General Physician'),
  Doctor(name: 'Dr. Rahul Mehta', specialty: 'Pediatrician'),
  Doctor(name: 'Dr. Anita Rao', specialty: 'Dermatologist'),
  Doctor(name: 'Dr. Vikram Singh', specialty: 'Cardiologist'),
];
