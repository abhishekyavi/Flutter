import 'package:material_ui/material_ui.dart';

// StatelessWidget is enough here: it only displays the data it receives.
class DetailsScreen extends StatelessWidget {
  const DetailsScreen({
    super.key,
    required this.name,
    required this.age,
    required this.gender,
    this.email,
  });

  final String name;
  final int age;
  final String gender;
  final String? email;

  @override
  Widget build(BuildContext context) {
    // The AppBar shows a back button automatically because this screen was pushed.
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration Details'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Thanks for registering, $name!',
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Card(
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.person),
                      title: const Text('Name'),
                      subtitle: Text(name),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.cake),
                      title: const Text('Age'),
                      subtitle: Text('$age'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.wc),
                      title: const Text('Gender'),
                      subtitle: Text(gender),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.email),
                      title: const Text('Email'),
                      subtitle: Text(email ?? 'Not provided'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
