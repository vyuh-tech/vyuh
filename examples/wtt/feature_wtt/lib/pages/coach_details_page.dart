import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../content/coach.dart';
import '../widgets/network_content_builder.dart';

class CoachDetailsPage extends StatelessWidget {
  final String id;

  const CoachDetailsPage({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coach Details'),
      ),
      body: NetworkContentBuilder<Coach>(
        future: () => vyuh.di.get<WttApi>().getCoach(id),
        builder: (context, coach) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: vyuh.content.buildContent(context, coach),
          );
        },
      ),
    );
  }
}
