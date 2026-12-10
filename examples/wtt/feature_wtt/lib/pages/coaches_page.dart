import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../content/coach.dart';
import '../widgets/network_content_builder.dart';

class CoachesPage extends StatelessWidget {
  const CoachesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coaches'),
      ),
      body: NetworkContentBuilder<List<Coach>>(
        future: () => vyuh.di.get<WttApi>().getCoaches(),
        builder: (context, coaches) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: coaches.length,
            itemBuilder: (context, index) {
              final coach = coaches[index];
              return GestureDetector(
                onTap: () {
                  vyuh.router.push('/wtt/coaches/${coach.id}');
                },
                child: vyuh.content.buildContent(context, coach),
              );
            },
          );
        },
      ),
    );
  }
}
