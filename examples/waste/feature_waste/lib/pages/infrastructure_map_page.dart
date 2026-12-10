import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class InfrastructureMapPage extends StatefulWidget {
  const InfrastructureMapPage({super.key});

  @override
  State<InfrastructureMapPage> createState() => _InfrastructureMapPageState();
}

class _InfrastructureMapPageState extends State<InfrastructureMapPage> {
  final MapController _mapController = MapController();
  final List<Facility> _facilities = [
    Facility(
      name: 'SF Recycling Center',
      type: FacilityType.recyclingPlant,
      location: const LatLng(37.7749, -122.4194), // San Francisco
      capacity: 1000,
      currentLoad: 750,
    ),
    Facility(
      name: 'Oakland Collection Hub',
      type: FacilityType.collectionCenter,
      location: const LatLng(37.8044, -122.2712), // Oakland
      capacity: 200,
      currentLoad: 150,
    ),
    Facility(
      name: 'San Jose Wasteland',
      type: FacilityType.wasteland,
      location: const LatLng(37.3382, -121.8863), // San Jose
      capacity: 5000,
      currentLoad: 3500,
    ),
    Facility(
      name: 'Berkeley Recycling',
      type: FacilityType.recyclingPlant,
      location: const LatLng(37.8715, -122.2730), // Berkeley
      capacity: 800,
      currentLoad: 600,
    ),
    Facility(
      name: 'Palo Alto Collection',
      type: FacilityType.collectionCenter,
      location: const LatLng(37.4419, -122.1430), // Palo Alto
      capacity: 300,
      currentLoad: 200,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Infrastructure Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.layers),
            onPressed: () {
              _showLayerOptions(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {
              _showFilterOptions(context);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: MapOptions(
                initialCenter: const LatLng(37.7749, -122.4194), // San Francisco center
                initialZoom: 9, // Adjusted zoom to show Bay Area
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.app',
                ),
                MarkerLayer(
                  markers: _facilities
                      .map(
                        (facility) => Marker(
                          point: facility.location,
                          width: 40,
                          height: 40,
                          child: GestureDetector(
                            onTap: () => _showFacilityDetails(facility),
                            child: Icon(
                              _getFacilityIcon(facility.type),
                              color: _getFacilityColor(facility.type),
                              size: 30,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
          _buildLegend(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddFacilityDialog(context);
        },
        child: const Icon(Icons.add_location),
      ),
    );
  }

  Widget _buildLegend() {
    return Container(
      padding: const EdgeInsets.all(8),
      color: Theme.of(context).colorScheme.surface,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: FacilityType.values.map((type) {
          return Row(
            children: [
              Icon(
                _getFacilityIcon(type),
                color: _getFacilityColor(type),
                size: 20,
              ),
              const SizedBox(width: 4),
              Text(
                type.toString().split('.').last,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  void _showLayerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => ListView(
        shrinkWrap: true,
        children: [
          const ListTile(
            title: Text('Map Layers'),
            tileColor: Colors.grey,
          ),
          CheckboxListTile(
            title: const Text('Recycling Plants'),
            value: true,
            onChanged: (value) {},
          ),
          CheckboxListTile(
            title: const Text('Collection Centers'),
            value: true,
            onChanged: (value) {},
          ),
          CheckboxListTile(
            title: const Text('Wastelands'),
            value: true,
            onChanged: (value) {},
          ),
          CheckboxListTile(
            title: const Text('Heat Map'),
            value: false,
            onChanged: (value) {},
          ),
        ],
      ),
    );
  }

  void _showFilterOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => ListView(
        shrinkWrap: true,
        children: [
          const ListTile(
            title: Text('Filters'),
            tileColor: Colors.grey,
          ),
          ListTile(
            title: const Text('Capacity'),
            trailing: const Text('> 500 tons'),
            onTap: () {},
          ),
          ListTile(
            title: const Text('Utilization'),
            trailing: const Text('> 75%'),
            onTap: () {},
          ),
          ListTile(
            title: const Text('Distance'),
            trailing: const Text('< 10 km'),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  void _showFacilityDetails(Facility facility) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              facility.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text('Type: ${facility.type.toString().split('.').last}'),
            const SizedBox(height: 8),
            Text(
                'Location: ${facility.location.latitude}, ${facility.location.longitude}'),
            const SizedBox(height: 8),
            Text('Capacity: ${facility.capacity} tons'),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: facility.currentLoad / facility.capacity,
              backgroundColor:
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
              valueColor: AlwaysStoppedAnimation<Color>(
                  Theme.of(context).colorScheme.primary),
            ),
            const SizedBox(height: 4),
            Text(
                'Current Load: ${facility.currentLoad} tons (${(facility.currentLoad / facility.capacity * 100).toStringAsFixed(1)}%)'),
          ],
        ),
      ),
    );
  }

  void _showAddFacilityDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Facility'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(labelText: 'Facility Name'),
            ),
            SizedBox(height: 8),
            TextField(
              decoration: InputDecoration(labelText: 'Capacity (tons)'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              // Add facility logic here
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  IconData _getFacilityIcon(FacilityType type) {
    switch (type) {
      case FacilityType.recyclingPlant:
        return Icons.recycling;
      case FacilityType.collectionCenter:
        return Icons.store;
      case FacilityType.wasteland:
        return Icons.landscape;
    }
  }

  Color _getFacilityColor(FacilityType type) {
    switch (type) {
      case FacilityType.recyclingPlant:
        return Colors.green;
      case FacilityType.collectionCenter:
        return Colors.blue;
      case FacilityType.wasteland:
        return Colors.orange;
    }
  }
}

enum FacilityType {
  recyclingPlant,
  collectionCenter,
  wasteland,
}

class Facility {
  final String name;
  final FacilityType type;
  final LatLng location;
  final double capacity;
  final double currentLoad;

  Facility({
    required this.name,
    required this.type,
    required this.location,
    required this.capacity,
    required this.currentLoad,
  });
}
