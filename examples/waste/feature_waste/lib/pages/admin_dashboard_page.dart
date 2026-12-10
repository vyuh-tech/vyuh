import 'package:material_ui/material_ui.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Control Center'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildQuickActions(context),
            const SizedBox(height: 24),
            _buildSystemStatus(context),
            const SizedBox(height: 24),
            _buildUserManagement(context),
            const SizedBox(height: 24),
            _buildAuditLog(context),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Quick Actions',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildActionButton(
                  context,
                  'Add User',
                  Icons.person_add,
                  Colors.blue,
                  () {},
                ),
                _buildActionButton(
                  context,
                  'Approve Requests',
                  Icons.approval,
                  Colors.green,
                  () {},
                ),
                _buildActionButton(
                  context,
                  'System Config',
                  Icons.settings,
                  Colors.orange,
                  () {},
                ),
                _buildActionButton(
                  context,
                  'Reports',
                  Icons.assessment,
                  Colors.purple,
                  () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    String label,
    IconData icon,
    Color color,
    VoidCallback onPressed,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, color: color),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    );
  }

  Widget _buildSystemStatus(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'System Status',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _buildStatusItem(
              context,
              'API Services',
              'Operational',
              Colors.green,
            ),
            const SizedBox(height: 12),
            _buildStatusItem(
              context,
              'Database',
              'High Load',
              Colors.orange,
            ),
            const SizedBox(height: 12),
            _buildStatusItem(
              context,
              'Storage',
              'Warning',
              Colors.red,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusItem(
    BuildContext context,
    String name,
    String status,
    Color color,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(name),
        Chip(
          label: Text(
            status,
            style: TextStyle(color: color),
          ),
          backgroundColor: color.withValues(alpha: 0.1),
        ),
      ],
    );
  }

  Widget _buildUserManagement(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'User Management',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text('View All'),
                ),
              ],
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 3,
            itemBuilder: (context, index) {
              return ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text('User ${index + 1}'),
                subtitle: Text(['Admin', 'Corporate', 'Collector'][index]),
                trailing: PopupMenuButton(
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Text('Edit'),
                    ),
                    const PopupMenuItem(
                      value: 'disable',
                      child: Text('Disable'),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text('Delete'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAuditLog(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Audit Log',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 5,
            itemBuilder: (context, index) {
              return ListTile(
                leading: Icon(
                  _getAuditIcon(index),
                  color: _getAuditColor(index),
                ),
                title: Text(_getAuditTitle(index)),
                subtitle: Text('2 hours ago'),
                dense: true,
              );
            },
          ),
        ],
      ),
    );
  }

  IconData _getAuditIcon(int index) {
    switch (index) {
      case 0:
        return Icons.person_add;
      case 1:
        return Icons.settings_applications;
      case 2:
        return Icons.security;
      case 3:
        return Icons.update;
      case 4:
        return Icons.warning;
      default:
        return Icons.info;
    }
  }

  Color _getAuditColor(int index) {
    switch (index) {
      case 0:
        return Colors.green;
      case 1:
        return Colors.blue;
      case 2:
        return Colors.orange;
      case 3:
        return Colors.purple;
      case 4:
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _getAuditTitle(int index) {
    switch (index) {
      case 0:
        return 'New user account created';
      case 1:
        return 'System settings updated';
      case 2:
        return 'Security alert detected';
      case 3:
        return 'Database backup completed';
      case 4:
        return 'Failed login attempt';
      default:
        return 'Unknown event';
    }
  }
}
