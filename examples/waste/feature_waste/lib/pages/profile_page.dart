import 'package:material_ui/material_ui.dart' hide Action;
import 'package:vyuh_core/vyuh_core.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await vyuh.auth.logout();

              if (!context.mounted) {
                return;
              }

              vyuh.router.go('/waste/login');
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const CircleAvatar(
            radius: 50,
            child: Icon(Icons.person, size: 50),
          ),
          const SizedBox(height: 24),
          const _ProfileInfoCard(
            title: 'Personal Information',
            children: [
              _ProfileField(label: 'Name', value: 'John Doe'),
              _ProfileField(label: 'Email', value: 'john.doe@example.com'),
              _ProfileField(label: 'Phone', value: '+1 234 567 8900'),
            ],
          ),
          const SizedBox(height: 16),
          const _ProfileInfoCard(
            title: 'Default Address',
            children: [
              _ProfileField(
                label: 'Address',
                value: '123 Main Street\nApt 4B\nCity, State 12345',
              ),
            ],
          ),
          const SizedBox(height: 16),
          const _ProfileInfoCard(
            title: 'Preferences',
            children: [
              _ProfileField(
                label: 'Preferred Pickup Time',
                value: 'Morning (8 AM - 12 PM)',
              ),
              _ProfileField(
                label: 'Notifications',
                value: 'Email, SMS',
              ),
            ],
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: () {
              // TODO: Implement edit profile
            },
            child: const Text('Edit Profile'),
          ),
        ],
      ),
    );
  }
}

class _ProfileInfoCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _ProfileInfoCard({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _ProfileField extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileField({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}
