import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../content/match.dart';
import '../widgets/network_content_builder.dart';

class MatchDetailsPage extends StatelessWidget {
  final String id;

  const MatchDetailsPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return NetworkContentBuilder<Match>(
      future: () => vyuh.di.get<WttApi>().getMatch(id),
      builder: (context, match) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Match Details'),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              child: vyuh.content.buildContent(context, match),
            ),
          ),
        );
      },
    );
  }
}
