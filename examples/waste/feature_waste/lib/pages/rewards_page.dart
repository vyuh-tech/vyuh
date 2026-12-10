import 'package:material_ui/material_ui.dart';

class RewardsPage extends StatelessWidget {
  const RewardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Rewards & Achievements'),
          bottom: const TabBar(
            tabs: [
              Tab(
                text: 'Rewards',
                icon: Icon(Icons.star),
              ),
              Tab(
                text: 'Achievements',
                icon: Icon(Icons.emoji_events),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _RewardsTab(),
            _AchievementsTab(),
          ],
        ),
      ),
    );
  }
}

class _RewardsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Your Points',
                    style: TextStyle(fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    '2,500',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              ElevatedButton.icon(
                onPressed: () {
                  // TODO: Navigate to redeem points
                },
                icon: const Icon(Icons.redeem),
                label: const Text('Redeem'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _rewards.length,
            itemBuilder: (context, index) {
              final reward = _rewards[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                    child: Text(
                      '${reward.points}',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(reward.title),
                  subtitle: Text(reward.description),
                  trailing: TextButton(
                    onPressed: reward.points <= 2500
                        ? () {
                            // TODO: Implement reward redemption
                          }
                        : null,
                    child: Text(reward.points <= 2500 ? 'Redeem' : 'Locked'),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  final List<_Reward> _rewards = [
    _Reward(
      points: 1000,
      title: 'Eco-friendly Water Bottle',
      description: 'Reusable water bottle made from recycled materials',
    ),
    _Reward(
      points: 2000,
      title: 'Shopping Voucher',
      description: '\$20 voucher for eco-friendly products',
    ),
    _Reward(
      points: 3000,
      title: 'Premium Membership',
      description: 'One month of premium features and benefits',
    ),
    _Reward(
      points: 5000,
      title: 'Tree Planting',
      description: 'We\'ll plant a tree in your name',
    ),
  ];
}

class _AchievementsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _achievements.length,
      itemBuilder: (context, index) {
        final achievement = _achievements[index];
        final isUnlocked = achievement.progress >= achievement.requiredProgress;

        return Card(
          child: ListTile(
            leading: Icon(
              achievement.icon,
              color: isUnlocked
                  ? Theme.of(context).colorScheme.primary
                  : Colors.grey,
            ),
            title: Text(achievement.title),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(achievement.description),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: achievement.progress / achievement.requiredProgress,
                  backgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 4),
                Text(
                  '${achievement.progress}/${achievement.requiredProgress} ${achievement.unit}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  final List<_Achievement> _achievements = [
    _Achievement(
      icon: Icons.recycling,
      title: 'Recycling Rookie',
      description: 'Recycle your first 10 items',
      progress: 8,
      requiredProgress: 10,
      unit: 'items',
    ),
    _Achievement(
      icon: Icons.eco,
      title: 'Green Warrior',
      description: 'Complete 5 waste-free weeks',
      progress: 5,
      requiredProgress: 5,
      unit: 'weeks',
    ),
    _Achievement(
      icon: Icons.group,
      title: 'Community Champion',
      description: 'Participate in 3 community clean-ups',
      progress: 1,
      requiredProgress: 3,
      unit: 'events',
    ),
    _Achievement(
      icon: Icons.trending_up,
      title: 'Waste Reducer',
      description: 'Reduce monthly waste by 50%',
      progress: 35,
      requiredProgress: 50,
      unit: '%',
    ),
  ];
}

class _Reward {
  final int points;
  final String title;
  final String description;

  _Reward({
    required this.points,
    required this.title,
    required this.description,
  });
}

class _Achievement {
  final IconData icon;
  final String title;
  final String description;
  final int progress;
  final int requiredProgress;
  final String unit;

  _Achievement({
    required this.icon,
    required this.title,
    required this.description,
    required this.progress,
    required this.requiredProgress,
    required this.unit,
  });
}
