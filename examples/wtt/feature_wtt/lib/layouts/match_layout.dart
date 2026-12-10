import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:mobx/mobx.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/wtt_api.dart';
import '../content/enums.dart';
import '../content/match.dart';
import '../content/team.dart';
import 'widgets/match_widgets.dart';

part 'match_layout.g.dart';

@JsonSerializable()
final class MatchLayout extends LayoutConfiguration<Match> {
  static const schemaName = '${Match.schemaName}.layout.default';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: MatchLayout.fromJson,
    title: 'Match Layout',
  );

  MatchLayout() : super(schemaType: schemaName);

  factory MatchLayout.fromJson(Map<String, dynamic> json) =>
      _$MatchLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Match content) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: content.status == MatchStatus.ongoing
          ? LiveMatchWidget(match: content)
          : NormalMatchWidget(match: content),
    );
  }
}

class LiveMatchWidget extends StatefulWidget {
  final Match match;

  const LiveMatchWidget({super.key, required this.match});

  @override
  State<LiveMatchWidget> createState() => _LiveMatchWidgetState();
}

class _LiveMatchWidgetState extends State<LiveMatchWidget> {
  ObservableStream<LiveMatch>? _liveScore;
  Function()? _unsubscribe;

  @override
  void initState() {
    super.initState();

    if (widget.match.status == MatchStatus.ongoing) {
      _subscribe();
    }
  }

  Future<void> _subscribe() async {
    final api = vyuh.di.get<WttApi>();
    final (stream, unsubscribe) = api.getLiveMatch(widget.match.id);
    _liveScore = stream;
    _unsubscribe = unsubscribe;
  }

  @override
  void didUpdateWidget(LiveMatchWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    final currentMatchStatus = widget.match.status;

    if (currentMatchStatus != _liveScore?.value?.status &&
        currentMatchStatus == MatchStatus.ongoing) {
      _subscribe();
    }
  }

  @override
  void dispose() {
    _unsubscribe?.call();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Observer(
      builder: (context) {
        final liveMatch = _liveScore?.value;
        final isLive = liveMatch?.status == MatchStatus.ongoing;
        final score = liveMatch?.score;
        final theme = Theme.of(context);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            MatchHeader(
              match: widget.match,
              status: liveMatch?.status ?? widget.match.status,
              isLive: isLive,
            ),
            if (widget.match.isTeamMatch)
              MatchTeams(
                match: widget.match,
                winner: score?.winner as Team?,
              )
            else
              MatchPlayers(
                match: widget.match,
                winner: score?.winner,
              ),
            const Divider(height: 1),
            ScoreHeader(isLive: isLive),
            if (score == null)
              Container(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Column(
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(
                      'Fetching live score...',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              )
            else
              vyuh.content.buildContent(context, score),
          ],
        );
      },
    );
  }
}

class NormalMatchWidget extends StatelessWidget {
  final Match match;

  const NormalMatchWidget({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        MatchHeader(
          match: match,
          status: match.status,
        ),
        if (match.isTeamMatch)
          MatchTeams(
            match: match,
            winner: match.score?.winner as Team?,
          )
        else
          MatchPlayers(
            match: match,
            winner: match.score?.winner,
          ),
        const Divider(height: 1),
        const ScoreHeader(),
        if (match.score != null)
          vyuh.content.buildContent(context, match.score!)
        else
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(
              'No score available',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}
