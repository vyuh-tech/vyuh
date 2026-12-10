import 'package:material_ui/material_ui.dart';

class EducationalHubPage extends StatelessWidget {
  const EducationalHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Educational Hub'),
          bottom: const TabBar(
            tabs: [
              Tab(
                text: 'Tips',
                icon: Icon(Icons.lightbulb_outline),
              ),
              Tab(
                text: 'Guides',
                icon: Icon(Icons.menu_book),
              ),
              Tab(
                text: 'News',
                icon: Icon(Icons.newspaper),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _TipsTab(),
            _GuidesTab(),
            _NewsTab(),
          ],
        ),
      ),
    );
  }
}

class _TipsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _tips.length,
      itemBuilder: (context, index) {
        final tip = _tips[index];
        return Card(
          child: ListTile(
            leading: Icon(tip.icon, color: Theme.of(context).colorScheme.primary),
            title: Text(tip.title),
            subtitle: Text(tip.description),
          ),
        );
      },
    );
  }

  final List<_Tip> _tips = [
    _Tip(
      icon: Icons.recycling,
      title: 'Separate Your Waste',
      description: 'Keep different bins for different types of waste to make recycling easier.',
    ),
    _Tip(
      icon: Icons.water_drop,
      title: 'Reduce Water Waste',
      description: 'Fix leaky faucets and use water-efficient appliances.',
    ),
    _Tip(
      icon: Icons.shopping_bag,
      title: 'Bring Reusable Bags',
      description: 'Always carry reusable bags when shopping to reduce plastic waste.',
    ),
    _Tip(
      icon: Icons.battery_charging_full,
      title: 'Proper Battery Disposal',
      description: 'Never throw batteries in regular trash. Use designated recycling points.',
    ),
  ];
}

class _GuidesTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _guides.length,
      itemBuilder: (context, index) {
        final guide = _guides[index];
        return Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 26),
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                ),
                child: Center(
                  child: Icon(
                    guide.icon,
                    size: 48,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      guide.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(guide.description),
                    const SizedBox(height: 8),
                    TextButton(
                      onPressed: () {
                        // TODO: Navigate to detailed guide
                      },
                      child: const Text('Read More'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  final List<_Guide> _guides = [
    _Guide(
      icon: Icons.compost,
      title: 'Composting 101',
      description: 'Learn how to start your own compost pile and reduce organic waste.',
    ),
    _Guide(
      icon: Icons.recycling,
      title: 'Recycling Guide',
      description: 'Comprehensive guide to recycling different materials properly.',
    ),
    _Guide(
      icon: Icons.eco,
      title: 'Zero Waste Living',
      description: 'Steps to reduce your waste and live a more sustainable lifestyle.',
    ),
  ];
}

class _NewsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _news.length,
      itemBuilder: (context, index) {
        final newsItem = _news[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  newsItem.date,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  newsItem.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(newsItem.summary),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () {
                    // TODO: Navigate to full article
                  },
                  child: const Text('Read Full Article'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  final List<_NewsItem> _news = [
    _NewsItem(
      date: '2025-01-08',
      title: 'New Recycling Center Opens',
      summary: 'A state-of-the-art recycling facility has opened in the city center.',
    ),
    _NewsItem(
      date: '2025-01-07',
      title: 'Plastic Ban Takes Effect',
      summary: 'City-wide ban on single-use plastics begins this month.',
    ),
    _NewsItem(
      date: '2025-01-06',
      title: 'Community Clean-up Drive',
      summary: 'Local residents organize weekly clean-up drives.',
    ),
  ];
}

class _Tip {
  final IconData icon;
  final String title;
  final String description;

  _Tip({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _Guide {
  final IconData icon;
  final String title;
  final String description;

  _Guide({
    required this.icon,
    required this.title,
    required this.description,
  });
}

class _NewsItem {
  final String date;
  final String title;
  final String summary;

  _NewsItem({
    required this.date,
    required this.title,
    required this.summary,
  });
}
