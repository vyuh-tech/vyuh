import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../layouts/match_layout.dart';
import 'enums.dart';
import 'player.dart';
import 'score.dart';
import 'team.dart';
import 'tournament.dart';

part 'match.g.dart';

@JsonSerializable()
final class Match extends ContentItem {
  static const schemaName = 'wtt.match';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Match.fromJson,
    title: 'Match',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: MatchLayout(),
    defaultLayoutDescriptor: MatchLayout.typeDescriptor,
  );

  static final descriptor = ContentDescriptor.createDefault(
    schemaType: schemaName,
    title: 'Match',
  );

  @JsonKey(name: '_id')
  final String id;

  final MatchType matchType;

  final Tournament tournament;
  final String round;
  final DateTime date;
  final MatchStatus status;

  // Singles match fields
  final Player? player1;
  final Player? player2;

  // Doubles match fields
  final Team? team1;
  final Team? team2;

  final Score? score;

  Match({
    required this.id,
    required this.matchType,
    required this.tournament,
    required this.round,
    required this.date,
    required this.status,
    this.player1,
    this.player2,
    this.team1,
    this.team2,
    this.score,
    super.layout,
    super.modifiers,
  }) : super(schemaType: schemaName);

  factory Match.fromJson(Map<String, dynamic> json) => _$MatchFromJson(json);

  bool get isTeamMatch => team1 != null && team2 != null;
  bool get isPlayerMatch => player1 != null && player2 != null;
}

@JsonSerializable()
final class LiveMatch {
  @JsonKey(name: '_id')
  final String id;

  final MatchStatus status;
  final Score? score;

  LiveMatch({
    required this.id,
    required this.status,
    this.score,
  });

  factory LiveMatch.fromJson(Map<String, dynamic> json) =>
      _$LiveMatchFromJson(json);
}
