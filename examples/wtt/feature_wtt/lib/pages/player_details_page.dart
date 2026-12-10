import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../content/match.dart';
import '../content/player.dart';
import '../layouts/match_summary_layout.dart';
import '../widgets/network_content_builder.dart';

class PlayerDetailsPage extends StatelessWidget {
  final String id;

  const PlayerDetailsPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Player Details'),
      ),
      body: NetworkContentBuilder<(Player, List<Match>)>(
        future: () async {
          return Future.wait([
            vyuh.di.get<WttApi>().getPlayer(id),
            vyuh.di.get<WttApi>().getMatches(playerId: id)
          ]).then((values) {
            final player = values[0] as Player;
            final matches = values[1] as List<Match>;
            return (player, matches);
          });
        },
        builder: (context, data) {
          final (player, matches) = data;

          final matchSummaryLayout = MatchSummaryLayout();

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      vyuh.content.buildContent(context, player),
                      const SizedBox(height: 16),
                      const Text('Recent Matches',
                          style: TextStyle(fontSize: 20)),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final match = matches[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: vyuh.content.buildContent(context, match,
                            layout: matchSummaryLayout),
                      );
                    },
                    childCount: matches.length,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
