import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../content/player.dart';
import '../layouts/player_summary_layout.dart';
import '../widgets/network_content_builder.dart';

class PlayersPage extends StatelessWidget {
  const PlayersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final summaryLayout = PlayerSummaryLayout();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Players'),
      ),
      body: NetworkContentBuilder<List<Player>>(
        future: () => vyuh.di.get<WttApi>().getPlayers(),
        builder: (context, players) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: ListView.separated(
              itemCount: players.length,
              itemBuilder: (context, index) {
                final player = players[index];
                return vyuh.content
                    .buildContent(context, player, layout: summaryLayout);
              },
              separatorBuilder: (BuildContext context, int index) =>
                  SizedBox(height: 16),
            ),
          );
        },
      ),
    );
  }
}
