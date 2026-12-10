import 'package:feature_wtt/feature_wtt.dart';
import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../layouts/tournament_summary_layout.dart';
import '../widgets/network_content_builder.dart';

class TournamentsPage extends StatelessWidget {
  const TournamentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final layout = TournamentSummaryLayout();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tournaments'),
      ),
      body: NetworkContentBuilder<List<Tournament>>(
        future: () => vyuh.di.get<WttApi>().getTournaments(),
        builder: (context, tournaments) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(height: 16),
              itemCount: tournaments.length,
              itemBuilder: (context, index) {
                final tournament = tournaments[index];
                return vyuh.content
                    .buildContent(context, tournament, layout: layout);
              },
            ),
          );
        },
      ),
    );
  }
}
