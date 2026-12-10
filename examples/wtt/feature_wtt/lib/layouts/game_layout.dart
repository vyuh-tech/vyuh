import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../content/score.dart';

part 'game_layout.g.dart';

@JsonSerializable()
final class GameLayout extends LayoutConfiguration<Game> {
  static const schemaName = '${Game.schemaName}.layout.default';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: GameLayout.fromJson,
    title: 'Game Layout',
  );

  GameLayout() : super(schemaType: schemaName);

  factory GameLayout.fromJson(Map<String, dynamic> json) =>
      _$GameLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Game content) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        Text(
          content.display,
          style: theme.textTheme.bodyLarge,
        ),
        Table(
          border: TableBorder.all(
            color: theme.colorScheme.outlineVariant,
            width: 1,
          ),
          defaultColumnWidth: const IntrinsicColumnWidth(),
          children: [
            TableRow(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  color: content.player1Wins
                      ? theme.colorScheme.primary.withValues(alpha: 0.1)
                      : null,
                  child: Text(
                    '${content.player1Score}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: content.player1Wins
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
            TableRow(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  color: !content.player1Wins
                      ? theme.colorScheme.primary.withValues(alpha: 0.1)
                      : null,
                  child: Text(
                    '${content.player2Score}',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: !content.player1Wins
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
