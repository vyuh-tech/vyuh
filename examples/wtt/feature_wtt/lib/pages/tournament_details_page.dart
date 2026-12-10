import 'package:feature_wtt/layouts/match_summary_layout.dart';
import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../content/match.dart';
import '../content/tournament.dart';
import '../widgets/network_content_builder.dart';

class TournamentDetailsPage extends StatelessWidget {
  final String id;

  const TournamentDetailsPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tournament Details'),
      ),
      body: NetworkContentBuilder<(Tournament, List<Match>)>(
        future: () async {
          return Future.wait([
            vyuh.di.get<WttApi>().getTournament(id),
            vyuh.di.get<WttApi>().getMatches(tournamentId: id),
          ]).then((values) {
            final tournament = values[0] as Tournament;
            final matches = values[1] as List<Match>;
            return (tournament, matches);
          });
        },
        builder: (context, data) {
          final (tournament, matches) = data;

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      vyuh.content.buildContent(context, tournament),
                      SizedBox(height: 16),
                      const Text('Tournament Matches',
                          style: TextStyle(fontSize: 20)),
                      SizedBox(height: 16),
                      for (var match in matches)
                        Padding(
                          padding: EdgeInsets.only(bottom: 16),
                          child: vyuh.content.buildContent(context, match,
                              layout: MatchSummaryLayout()),
                        )
                    ],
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
