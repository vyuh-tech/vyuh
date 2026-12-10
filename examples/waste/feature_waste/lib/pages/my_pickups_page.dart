import 'package:material_ui/material_ui.dart';

class MyPickupsPage extends StatelessWidget {
  const MyPickupsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Pickups'),
          bottom: const TabBar(
            tabs: [
              Tab(
                text: 'Upcoming',
                icon: Icon(Icons.calendar_today),
              ),
              Tab(
                text: 'History',
                icon: Icon(Icons.history),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _PickupsList(
              pickups: _getMockUpcomingPickups(),
              isUpcoming: true,
            ),
            _PickupsList(
              pickups: _getMockHistoryPickups(),
              isUpcoming: false,
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getMockUpcomingPickups() {
    return [
      {
        'date': DateTime.now().add(const Duration(days: 2)),
        'type': 'Household',
        'status': 'Scheduled',
        'address': '123 Main St, City',
      },
      {
        'date': DateTime.now().add(const Duration(days: 5)),
        'type': 'Recyclable',
        'status': 'Scheduled',
        'address': '456 Oak Ave, City',
      },
    ];
  }

  List<Map<String, dynamic>> _getMockHistoryPickups() {
    return [
      {
        'date': DateTime.now().subtract(const Duration(days: 2)),
        'type': 'Household',
        'status': 'Completed',
        'address': '789 Pine St, City',
      },
      {
        'date': DateTime.now().subtract(const Duration(days: 7)),
        'type': 'Hazardous',
        'status': 'Completed',
        'address': '321 Elm St, City',
      },
    ];
  }
}

class _PickupsList extends StatelessWidget {
  final List<Map<String, dynamic>> pickups;
  final bool isUpcoming;

  const _PickupsList({
    required this.pickups,
    required this.isUpcoming,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: pickups.length,
      itemBuilder: (context, index) {
        final pickup = pickups[index];
        return Card(
          child: ListTile(
            leading: Icon(
              isUpcoming ? Icons.schedule : Icons.check_circle,
              color: isUpcoming ? Colors.orange : Colors.green,
            ),
            title: Text(pickup['address']),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Date: ${(pickup['date'] as DateTime).toLocal().toString().split(' ')[0]}',
                ),
                Text('Type: ${pickup['type']}'),
                Text('Status: ${pickup['status']}'),
              ],
            ),
            isThreeLine: true,
          ),
        );
      },
    );
  }
}
