import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../content/umpire.dart';
import '../widgets/network_content_builder.dart';

class UmpireDetailsPage extends StatelessWidget {
  final String id;

  const UmpireDetailsPage({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Umpire Details'),
      ),
      body: NetworkContentBuilder<Umpire>(
        future: () => vyuh.di.get<WttApi>().getUmpire(id),
        builder: (context, umpire) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: vyuh.content.buildContent(context, umpire),
          );
        },
      ),
    );
  }
}
