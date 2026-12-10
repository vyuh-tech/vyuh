import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../content/score.dart';

part 'score_layout.g.dart';

@JsonSerializable()
final class ScoreLayout extends LayoutConfiguration<Score> {
  static const schemaName = '${Score.schemaName}.layout.default';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: ScoreLayout.fromJson,
    title: 'Score Layout',
  );

  ScoreLayout() : super(schemaType: schemaName);

  factory ScoreLayout.fromJson(Map<String, dynamic> json) =>
      _$ScoreLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Score content) {
    final theme = Theme.of(context);

    return Container(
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
        spacing: 16,
        children: [
          Row(
            children: [
              Icon(
                Icons.sports_tennis,
                size: 16,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(width: 8),
              Text(
                'Games',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Table(
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(1),
              2: FlexColumnWidth(1),
            },
            children: [
              TableRow(
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8),
                  ),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      'Game',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      'P1',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      'P2',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              for (var i = 0; i < content.games.length; i++)
                TableRow(
                  decoration: BoxDecoration(
                    color: i.isEven
                        ? theme.colorScheme.surfaceContainerLow
                        : theme.colorScheme.surface,
                    border: Border(
                      bottom: BorderSide(
                        color: theme.colorScheme.outlineVariant,
                        width: 1,
                      ),
                    ),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        'Game ${i + 1}',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 4,
                        children: [
                          if (!content.games[i].isOver &&
                              content.games[i].servingPlayer ==
                                  ServingPlayer.player1)
                            Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: theme.colorScheme.primary.withAlpha(51),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.sports_tennis,
                                  size: 12,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          Text(
                            content.games[i].player1Score.toString(),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: content.games[i].player1Score >
                                      content.games[i].player2Score
                                  ? FontWeight.bold
                                  : null,
                              color: content.games[i].player1Score >
                                      content.games[i].player2Score
                                  ? theme.colorScheme.primary
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        spacing: 4,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (!content.games[i].isOver &&
                              content.games[i].servingPlayer ==
                                  ServingPlayer.player2)
                            Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: theme.colorScheme.primary.withAlpha(51),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.sports_tennis,
                                  size: 12,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ),
                          Text(
                            content.games[i].player2Score.toString(),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: content.games[i].player2Score >
                                      content.games[i].player1Score
                                  ? FontWeight.bold
                                  : null,
                              color: content.games[i].player2Score >
                                      content.games[i].player1Score
                                  ? theme.colorScheme.primary
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
            ],
          ),
          if (content.winner != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4,
              children: [
                Text(
                  'Final Score: ',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color:
                          content.gamesWonByPlayer1 > content.gamesWonByPlayer2
                              ? theme.colorScheme.primary
                              : theme.colorScheme.surfaceDim,
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    color: content.gamesWonByPlayer1 > content.gamesWonByPlayer2
                        ? theme.colorScheme.primary.withValues(alpha: 0.2)
                        : null,
                  ),
                  child: Text(
                    content.gamesWonByPlayer1.toString(),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Text('-'),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color:
                          content.gamesWonByPlayer2 > content.gamesWonByPlayer1
                              ? theme.colorScheme.primary
                              : theme.colorScheme.surfaceDim,
                    ),
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    color: content.gamesWonByPlayer2 > content.gamesWonByPlayer1
                        ? theme.colorScheme.primary.withValues(alpha: 0.2)
                        : null,
                  ),
                  child: Text(
                    content.gamesWonByPlayer2.toString(),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
