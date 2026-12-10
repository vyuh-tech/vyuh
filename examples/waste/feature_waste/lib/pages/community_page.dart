import 'package:material_ui/material_ui.dart';

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Community'),
          bottom: const TabBar(
            tabs: [
              Tab(
                text: 'Events',
                icon: Icon(Icons.event),
              ),
              Tab(
                text: 'Feed',
                icon: Icon(Icons.feed),
              ),
              Tab(
                text: 'Leaderboard',
                icon: Icon(Icons.leaderboard),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _EventsTab(),
            _FeedTab(),
            _LeaderboardTab(),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            // TODO: Implement create post/event
          },
          child: const Icon(Icons.add),
        ),
      ),
    );
  }
}

class _EventsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _events.length,
      itemBuilder: (context, index) {
        final event = _events[index];
        return Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withValues(alpha: 26),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(12),
                  ),
                ),
                child: Center(
                  child: Icon(
                    event.icon,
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
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today,
                          size: 16,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(width: 8),
                        Text(
                          event.date,
                          style: TextStyle(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      event.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(event.description),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            // TODO: Implement join event
                          },
                          child: const Text('Join Event'),
                        ),
                        const SizedBox(width: 8),
                        TextButton.icon(
                          onPressed: () {
                            // TODO: Implement share event
                          },
                          icon: const Icon(Icons.share),
                          label: const Text('Share'),
                        ),
                      ],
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

  final List<_Event> _events = [
    _Event(
      icon: Icons.cleaning_services,
      title: 'Beach Cleanup Drive',
      description: 'Join us for a community beach cleanup this weekend.',
      date: '2025-01-15',
    ),
    _Event(
      icon: Icons.recycling,
      title: 'Recycling Workshop',
      description: 'Learn proper recycling techniques from experts.',
      date: '2025-01-20',
    ),
    _Event(
      icon: Icons.eco,
      title: 'Tree Planting Day',
      description: 'Help us make our city greener!',
      date: '2025-01-25',
    ),
  ];
}

class _FeedTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: Text(
                        post.author[0],
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.author,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          post.timeAgo,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(post.content),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        // TODO: Implement like
                      },
                      icon: const Icon(Icons.thumb_up_outlined),
                      label: Text('${post.likes}'),
                    ),
                    TextButton.icon(
                      onPressed: () {
                        // TODO: Implement comment
                      },
                      icon: const Icon(Icons.comment_outlined),
                      label: Text('${post.comments}'),
                    ),
                    TextButton.icon(
                      onPressed: () {
                        // TODO: Implement share
                      },
                      icon: const Icon(Icons.share),
                      label: const Text('Share'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  final List<_Post> _posts = [
    _Post(
      author: 'Jane Smith',
      timeAgo: '2h ago',
      content: 'Just completed my first zero-waste week! Here are some tips...',
      likes: 24,
      comments: 8,
    ),
    _Post(
      author: 'John Doe',
      timeAgo: '5h ago',
      content: 'Found this amazing eco-friendly store in downtown. Check it out!',
      likes: 15,
      comments: 3,
    ),
    _Post(
      author: 'Sarah Wilson',
      timeAgo: '1d ago',
      content: 'Started composting last month. The results are amazing!',
      likes: 42,
      comments: 12,
    ),
  ];
}

class _LeaderboardTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _leaderboard.length,
      itemBuilder: (context, index) {
        final entry = _leaderboard[index];
        final isTopThree = index < 3;

        return Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: isTopThree
                  ? Theme.of(context).colorScheme.primary
                  : Colors.grey[300],
              child: isTopThree
                  ? Icon(
                      Icons.emoji_events,
                      color: Colors.white,
                      size: 20,
                    )
                  : Text(
                      '${index + 1}',
                      style: TextStyle(
                        color: isTopThree ? Colors.white : Colors.grey[600],
                      ),
                    ),
            ),
            title: Text(entry.name),
            subtitle: Text('${entry.points} points'),
            trailing: Text(
              entry.badge,
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }

  final List<_LeaderboardEntry> _leaderboard = [
    _LeaderboardEntry(
      name: 'Sarah Wilson',
      points: 2500,
      badge: 'Eco Warrior',
    ),
    _LeaderboardEntry(
      name: 'John Doe',
      points: 2200,
      badge: 'Green Champion',
    ),
    _LeaderboardEntry(
      name: 'Jane Smith',
      points: 2000,
      badge: 'Recycling Pro',
    ),
    _LeaderboardEntry(
      name: 'Mike Johnson',
      points: 1800,
      badge: 'Earth Guardian',
    ),
    _LeaderboardEntry(
      name: 'Emily Brown',
      points: 1600,
      badge: 'Eco Enthusiast',
    ),
  ];
}

class _Event {
  final IconData icon;
  final String title;
  final String description;
  final String date;

  _Event({
    required this.icon,
    required this.title,
    required this.description,
    required this.date,
  });
}

class _Post {
  final String author;
  final String timeAgo;
  final String content;
  final int likes;
  final int comments;

  _Post({
    required this.author,
    required this.timeAgo,
    required this.content,
    required this.likes,
    required this.comments,
  });
}

class _LeaderboardEntry {
  final String name;
  final int points;
  final String badge;

  _LeaderboardEntry({
    required this.name,
    required this.points,
    required this.badge,
  });
}
