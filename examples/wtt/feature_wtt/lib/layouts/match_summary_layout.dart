import 'package:feature_wtt/feature_wtt.dart';
import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

part 'match_summary_layout.g.dart';

@JsonSerializable()
final class MatchSummaryLayout extends LayoutConfiguration<Match> {
  static const schemaName = '${Match.schemaName}.layout.summary';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: MatchSummaryLayout.fromJson,
    title: 'Match Summary Layout',
  );

  MatchSummaryLayout() : super(schemaType: schemaName);

  factory MatchSummaryLayout.fromJson(Map<String, dynamic> json) =>
      _$MatchSummaryLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Match content) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {
        vyuh.router.push('/wtt/matches/${content.id}');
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
            // Tournament Info
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      content.tournament.title,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: theme.colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    content.round,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Players/Teams
            if (content.isTeamMatch)
              _buildTeamSummary(theme, content)
            else
              _buildPlayerSummary(theme, content),

            const SizedBox(height: 12),

            // Status Badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: content.status.color,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                content.status.name.toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerSummary(ThemeData theme, Match match) {
    final winner = match.score?.winner;

    return Row(
      children: [
        Expanded(
          child: Text(
            match.player1?.name ?? '',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: winner?.id == match.player1?.id
                  ? FontWeight.bold
                  : FontWeight.normal,
              color: winner?.id == match.player1?.id
                  ? theme.colorScheme.primary
                  : null,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'vs',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: Text(
            match.player2?.name ?? '',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: winner?.id == match.player2?.id
                  ? FontWeight.bold
                  : FontWeight.normal,
              color: winner?.id == match.player2?.id
                  ? theme.colorScheme.primary
                  : null,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  Widget _buildTeamSummary(ThemeData theme, Match match) {
    final winner = match.score?.winner;

    return Row(
      children: [
        Expanded(
          child: Text(
            match.team1?.name ?? '',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: winner?.id == match.team1?.id
                  ? FontWeight.bold
                  : FontWeight.normal,
              color: winner?.id == match.team1?.id
                  ? theme.colorScheme.primary
                  : null,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 12),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'vs',
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Expanded(
          child: Text(
            match.team2?.name ?? '',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: winner?.id == match.team2?.id
                  ? FontWeight.bold
                  : FontWeight.normal,
              color: winner?.id == match.team2?.id
                  ? theme.colorScheme.primary
                  : null,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
