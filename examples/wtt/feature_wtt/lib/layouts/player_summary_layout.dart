import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;

import '../content/player.dart';

part 'player_summary_layout.g.dart';

@JsonSerializable()
final class PlayerSummaryLayout extends LayoutConfiguration<Player> {
  static const schemaName = '${Player.schemaName}.layout.summary';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: PlayerSummaryLayout.fromJson,
    title: 'Player Summary Layout',
  );

  PlayerSummaryLayout() : super(schemaType: schemaName);

  factory PlayerSummaryLayout.fromJson(Map<String, dynamic> json) =>
      _$PlayerSummaryLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Player content) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        vyuh.router.push('/wtt/players/${content.id}');
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: theme.colorScheme.outlineVariant,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (content.photo != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: ContentImage(
                    ref: content.photo!,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            const SizedBox(height: 12),
            Text(
              content.name,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Row(
              spacing: 16,
              children: [
                Expanded(
                  child: Row(
                    spacing: 4,
                    children: [
                      Icon(
                        Icons.flag,
                        size: 16,
                        color: theme.colorScheme.primary,
                      ),
                      Expanded(
                        child: Text(
                          content.country,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                if (content.gender != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      content.gender!.name,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            if (content.ranking != null) ...[
              const SizedBox(height: 8),
              Row(
                spacing: 4,
                children: [
                  Icon(
                    Icons.trending_up,
                    size: 16,
                    color: theme.colorScheme.primary,
                  ),
                  Text(
                    'Rank: ${content.ranking}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
