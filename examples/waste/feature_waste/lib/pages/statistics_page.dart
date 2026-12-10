import 'package:material_ui/material_ui.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Waste Statistics'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _StatCard(
            title: 'Monthly Overview',
            child: Column(
              children: [
                _StatItem(
                  label: 'Total Waste',
                  value: '245 kg',
                  icon: Icons.delete_outline,
                  color: Colors.red.shade300,
                ),
                const SizedBox(height: 16),
                _StatItem(
                  label: 'Recycled',
                  value: '180 kg',
                  icon: Icons.recycling,
                  color: Colors.green.shade300,
                ),
                const SizedBox(height: 16),
                _StatItem(
                  label: 'Carbon Offset',
                  value: '120 kg',
                  icon: Icons.eco,
                  color: Colors.blue.shade300,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _StatCard(
            title: 'Waste Composition',
            child: Column(
              children: [
                _ProgressBar(
                  label: 'Organic',
                  value: 0.45,
                  color: Colors.green,
                ),
                const SizedBox(height: 8),
                _ProgressBar(
                  label: 'Recyclable',
                  value: 0.30,
                  color: Colors.blue,
                ),
                const SizedBox(height: 8),
                _ProgressBar(
                  label: 'Non-recyclable',
                  value: 0.25,
                  color: Colors.red,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _StatCard(
            title: 'Collection Frequency',
            child: Column(
              children: [
                _StatItem(
                  label: 'Weekly Average',
                  value: '3 pickups',
                  icon: Icons.calendar_today,
                  color: Colors.purple.shade300,
                ),
                const SizedBox(height: 16),
                _StatItem(
                  label: 'Most Common Day',
                  value: 'Wednesday',
                  icon: Icons.schedule,
                  color: Colors.orange.shade300,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final Widget child;

  const _StatCard({
    required this.title,
    required this.child,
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
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              Text(
                value,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final String label;
  final double value;
  final Color color;

  const _ProgressBar({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label),
            Text('${(value * 100).toInt()}%'),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: value,
          backgroundColor: color.withValues(alpha: 0.2),
          valueColor: AlwaysStoppedAnimation<Color>(color),
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}
