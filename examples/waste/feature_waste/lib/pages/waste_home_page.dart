import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

class WasteHomePage extends StatelessWidget {
  const WasteHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const SliverAppBar(
            title: Text('Waste Management'),
            floating: true,
            snap: true,
          ),
          const SliverPadding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Features',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SliverPadding(
            padding: EdgeInsets.all(16),
            sliver: _FeaturesGrid(),
          ),
          const SliverPadding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 0),
            sliver: SliverToBoxAdapter(
              child: Text(
                'Enterprise',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SliverPadding(
            padding: EdgeInsets.all(16),
            sliver: _EnterpriseGrid(),
          ),
          const SliverPadding(
            padding: EdgeInsets.only(bottom: 24),
            sliver: SliverToBoxAdapter(child: SizedBox.shrink()),
          ),
        ],
      ),
    );
  }
}

class _FeaturesGrid extends StatelessWidget {
  const _FeaturesGrid();

  @override
  Widget build(BuildContext context) {
    return const SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 3 / 4,
      ),
      delegate: SliverChildListDelegate.fixed([
        _MenuCard(
          title: 'Schedule Pickup',
          description: 'Schedule a waste pickup',
          icon: Icons.schedule,
          color: Colors.blue,
          route: '/waste/home/schedule',
        ),
        _MenuCard(
          title: 'My Pickups',
          description: 'View pickup history',
          icon: Icons.history,
          color: Colors.green,
          route: '/waste/home/pickups',
        ),
        _MenuCard(
          title: 'Analytics',
          description: 'View waste analytics',
          icon: Icons.analytics,
          color: Colors.purple,
          route: '/waste/home/analytics',
        ),
        _MenuCard(
          title: 'Guidelines',
          description: 'Recycling guidelines',
          icon: Icons.info_outline,
          color: Colors.orange,
          route: '/waste/home/guidelines',
        ),
        _MenuCard(
          title: 'Scanner',
          description: 'Scan waste items',
          icon: Icons.qr_code_scanner,
          color: Colors.teal,
          route: '/waste/home/scanner',
        ),
        _MenuCard(
          title: 'Learn',
          description: 'Educational resources',
          icon: Icons.school,
          color: Colors.indigo,
          route: '/waste/home/learn',
        ),
        _MenuCard(
          title: 'Community',
          description: 'Join community events',
          icon: Icons.people,
          color: Colors.pink,
          route: '/waste/home/community',
        ),
        _MenuCard(
          title: 'Rewards',
          description: 'View rewards & achievements',
          icon: Icons.stars,
          color: Colors.amber,
          route: '/waste/home/rewards',
        ),
      ]),
    );
  }
}

class _EnterpriseGrid extends StatelessWidget {
  const _EnterpriseGrid();

  @override
  Widget build(BuildContext context) {
    return const SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 3 / 4,
      ),
      delegate: SliverChildListDelegate.fixed([
        _EnterpriseCard(
          title: 'Infrastructure Map',
          icon: Icons.map,
          color: Colors.blue,
          route: '/waste/home/infrastructure',
        ),
        _EnterpriseCard(
          title: 'Corporate Dashboard',
          icon: Icons.business,
          color: Colors.purple,
          route: '/waste/home/corporate',
        ),
        _EnterpriseCard(
          title: 'Admin Control',
          icon: Icons.admin_panel_settings,
          color: Colors.orange,
          route: '/waste/home/admin',
        ),
      ]),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String route;

  const _MenuCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go(route),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withAlpha(25),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 32,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: Theme.of(context).textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EnterpriseCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final String route;

  const _EnterpriseCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.go(route),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withAlpha(25),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
