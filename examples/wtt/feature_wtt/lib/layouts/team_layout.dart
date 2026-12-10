import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../content/team.dart';

part 'team_layout.g.dart';

@JsonSerializable()
final class TeamLayout extends LayoutConfiguration<Team> {
  static const schemaName = '${Team.schemaName}.layout.default';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: TeamLayout.fromJson,
    title: 'Team Layout',
  );

  TeamLayout() : super(schemaType: schemaName);

  factory TeamLayout.fromJson(Map<String, dynamic> json) =>
      _$TeamLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Team content) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(content.name, style: theme.textTheme.titleLarge),
            const SizedBox(height: 16),
            Row(
              children: [
                vyuh.content.buildContent(context, content.player1),
                const SizedBox(width: 16),
                Text('&', style: theme.textTheme.titleMedium),
                const SizedBox(width: 16),
                vyuh.content.buildContent(context, content.player2),
              ],
            ),
            const SizedBox(height: 8),
            Text(content.country, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
