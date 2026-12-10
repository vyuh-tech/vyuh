import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;

import '../content/coach.dart';

part 'coach_layout.g.dart';

@JsonSerializable()
final class CoachLayout extends LayoutConfiguration<Coach> {
  static const schemaName = '${Coach.schemaName}.layout.default';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: CoachLayout.fromJson,
    title: 'Coach Layout',
  );

  CoachLayout() : super(schemaType: schemaName);

  factory CoachLayout.fromJson(Map<String, dynamic> json) =>
      _$CoachLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Coach content) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (content.photo != null)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: ContentImage(
                  ref: content.photo!,
                ),
              ),
            const SizedBox(height: 16),
            Text(
              content.name,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              content.country,
              style: theme.textTheme.bodyLarge,
            ),
            if (content.biography != null) ...[
              const SizedBox(height: 16),
              Text(
                content.biography!,
                style: theme.textTheme.bodyMedium,
              ),
            ],
            if (content.specialization != null) ...[
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: content.specialization!
                    .map((spec) => Chip(
                          label: Text(spec),
                          backgroundColor: theme.colorScheme.surfaceContainer,
                        ))
                    .toList(),
              ),
            ],
            if (content.achievements != null) ...[
              const SizedBox(height: 16),
              Text(
                'Achievements',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...content.achievements!.map(
                (achievement) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    '• $achievement',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            ],
            if (content.activePlayers != null) ...[
              const SizedBox(height: 16),
              Text(
                'Active Players',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...content.activePlayers!.map(
                (player) => ListTile(
                  title: Text(player.name),
                  subtitle: Text(player.country),
                  leading: player.photo != null
                      ? ContentImage(
                          ref: player.photo!,
                          width: 40,
                          height: 40,
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
