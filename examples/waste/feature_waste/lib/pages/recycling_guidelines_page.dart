import 'package:material_ui/material_ui.dart';

class RecyclingGuidelinesPage extends StatelessWidget {
  const RecyclingGuidelinesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recycling Guidelines'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _GuidelineCard(
            category: 'Paper & Cardboard',
            icon: Icons.article_outlined,
            color: Colors.blue,
            items: [
              'Newspapers and magazines',
              'Cardboard boxes (flattened)',
              'Office paper',
              'Paper bags',
            ],
            notAllowed: [
              'Wax-coated paper',
              'Soiled paper',
              'Tissues and paper towels',
            ],
          ),
          const SizedBox(height: 16),
          _GuidelineCard(
            category: 'Plastic',
            icon: Icons.local_drink_outlined,
            color: Colors.green,
            items: [
              'PET bottles',
              'HDPE containers',
              'Plastic packaging',
              'Clean plastic bags',
            ],
            notAllowed: [
              'Styrofoam',
              'Plastic with food residue',
              'Medical waste',
            ],
          ),
          const SizedBox(height: 16),
          _GuidelineCard(
            category: 'Glass',
            icon: Icons.wine_bar_outlined,
            color: Colors.amber,
            items: [
              'Glass bottles',
              'Glass jars',
              'Glass containers',
            ],
            notAllowed: [
              'Broken glass',
              'Window glass',
              'Light bulbs',
              'Ceramics',
            ],
          ),
          const SizedBox(height: 16),
          _GuidelineCard(
            category: 'Metal',
            icon: Icons.inventory_2_outlined,
            color: Colors.grey,
            items: [
              'Aluminum cans',
              'Steel cans',
              'Metal containers',
              'Clean foil',
            ],
            notAllowed: [
              'Paint cans',
              'Aerosol cans',
              'Electronics',
            ],
          ),
          const SizedBox(height: 16),
          _TipsCard(),
        ],
      ),
    );
  }
}

class _GuidelineCard extends StatelessWidget {
  final String category;
  final IconData icon;
  final Color color;
  final List<String> items;
  final List<String> notAllowed;

  const _GuidelineCard({
    required this.category,
    required this.icon,
    required this.color,
    required this.items,
    required this.notAllowed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color),
          ),
          title: Text(category),
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Acceptable Items',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.green,
                        ),
                  ),
                  const SizedBox(height: 8),
                  ...items.map((item) => _BulletPoint(
                        text: item,
                        color: Colors.green,
                      )),
                  const SizedBox(height: 16),
                  Text(
                    'Not Acceptable',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Colors.red,
                        ),
                  ),
                  const SizedBox(height: 8),
                  ...notAllowed.map((item) => _BulletPoint(
                        text: item,
                        color: Colors.red,
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BulletPoint extends StatelessWidget {
  final String text;
  final Color color;

  const _BulletPoint({
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            color == Colors.green ? Icons.check_circle : Icons.cancel,
            color: color,
            size: 16,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class _TipsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lightbulb_outline, color: Colors.amber.shade700),
                const SizedBox(width: 8),
                Text(
                  'Pro Tips',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            _TipItem(
              tip: 'Rinse containers before recycling',
              description:
                  'Clean containers ensure better recycling quality and prevent contamination.',
            ),
            const SizedBox(height: 12),
            _TipItem(
              tip: 'Remove caps and lids',
              description:
                  'Different materials should be separated for proper recycling.',
            ),
            const SizedBox(height: 12),
            _TipItem(
              tip: 'Flatten cardboard boxes',
              description:
                  'This saves space and makes transportation more efficient.',
            ),
          ],
        ),
      ),
    );
  }
}

class _TipItem extends StatelessWidget {
  final String tip;
  final String description;

  const _TipItem({
    required this.tip,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          tip,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
