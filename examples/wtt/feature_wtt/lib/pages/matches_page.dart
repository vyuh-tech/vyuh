import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../content/match.dart';
import '../layouts/match_summary_layout.dart';
import '../widgets/network_content_builder.dart';

class MatchesPage extends StatelessWidget {
  const MatchesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final summaryLayout = MatchSummaryLayout();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Matches'),
      ),
      body: NetworkContentBuilder<List<Match>>(
        future: () => vyuh.di.get<WttApi>().getMatches(),
        builder: (context, matches) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: matches.length,
            itemBuilder: (context, index) {
              final match = matches[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: vyuh.content.buildContent(
                  context,
                  match,
                  layout: summaryLayout,
                ),
              );
            },
          );
        },
      ),
    );
  }
}
