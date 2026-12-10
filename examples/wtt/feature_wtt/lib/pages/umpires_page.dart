import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../content/umpire.dart';
import '../widgets/network_content_builder.dart';

class UmpiresPage extends StatelessWidget {
  const UmpiresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Umpires'),
      ),
      body: NetworkContentBuilder<List<Umpire>>(
        future: () => vyuh.di.get<WttApi>().getUmpires(),
        builder: (context, umpires) {
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: umpires.length,
            itemBuilder: (context, index) {
              final umpire = umpires[index];
              return GestureDetector(
                onTap: () {
                  vyuh.router.push('/wtt/umpires/${umpire.id}');
                },
                child: vyuh.content.buildContent(context, umpire),
              );
            },
          );
        },
      ),
    );
  }
}
