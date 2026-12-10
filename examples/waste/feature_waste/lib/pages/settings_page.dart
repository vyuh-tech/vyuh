import 'package:material_ui/material_ui.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _locationEnabled = true;
  String _preferredTime = 'Morning';
  String _language = 'English';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        children: [
          _SettingsSection(
            title: 'Notifications',
            children: [
              SwitchListTile(
                title: const Text('Enable Notifications'),
                subtitle: const Text('Get updates about your waste pickups'),
                value: _notificationsEnabled,
                onChanged: (value) {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                },
              ),
              const Divider(),
              ListTile(
                title: const Text('Notification Sound'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Implement notification sound selection
                },
              ),
            ],
          ),
          _SettingsSection(
            title: 'Location',
            children: [
              SwitchListTile(
                title: const Text('Location Services'),
                subtitle:
                    const Text('Allow access to your location for better service'),
                value: _locationEnabled,
                onChanged: (value) {
                  setState(() {
                    _locationEnabled = value;
                  });
                },
              ),
            ],
          ),
          _SettingsSection(
            title: 'Preferences',
            children: [
              ListTile(
                title: const Text('Preferred Pickup Time'),
                subtitle: Text(_preferredTime),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showTimePreferenceDialog();
                },
              ),
              const Divider(),
              ListTile(
                title: const Text('Language'),
                subtitle: Text(_language),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  _showLanguageDialog();
                },
              ),
            ],
          ),
          _SettingsSection(
            title: 'About',
            children: [
              ListTile(
                title: const Text('Version'),
                subtitle: const Text('1.0.0'),
              ),
              const Divider(),
              ListTile(
                title: const Text('Terms of Service'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Show terms of service
                },
              ),
              const Divider(),
              ListTile(
                title: const Text('Privacy Policy'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  // TODO: Show privacy policy
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showTimePreferenceDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Preferred Pickup Time'),
          content: RadioGroup<String>(
            groupValue: _preferredTime,
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _preferredTime = value;
                });
                Navigator.pop(context);
              }
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile(
                  title: const Text('Morning (8 AM - 12 PM)'),
                  value: 'Morning',
                ),
                RadioListTile(
                  title: const Text('Afternoon (12 PM - 4 PM)'),
                  value: 'Afternoon',
                ),
                RadioListTile(
                  title: const Text('Evening (4 PM - 8 PM)'),
                  value: 'Evening',
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Select Language'),
          content: RadioGroup<String>(
            groupValue: _language,
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _language = value;
                });
                Navigator.pop(context);
              }
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile(
                  title: const Text('English'),
                  value: 'English',
                ),
                RadioListTile(
                  title: const Text('Spanish'),
                  value: 'Spanish',
                ),
                RadioListTile(
                  title: const Text('French'),
                  value: 'French',
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Theme.of(context).colorScheme.primary,
                ),
          ),
        ),
        ...children,
      ],
    );
  }
}
