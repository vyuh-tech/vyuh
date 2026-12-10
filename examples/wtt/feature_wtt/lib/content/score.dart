import 'package:feature_wtt/content/player.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../layouts/game_layout.dart';
import '../layouts/score_layout.dart';
import 'team.dart';

part 'score.g.dart';

enum ServingPlayer {
  player1,
  player2,
}

@JsonSerializable()
final class Game extends ContentItem {
  static const schemaName = 'wtt.game';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Game.fromJson,
    title: 'Game',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: GameLayout(),
    defaultLayoutDescriptor: GameLayout.typeDescriptor,
  );

  static final descriptor = ContentDescriptor.createDefault(
    schemaType: schemaName,
    title: 'Game',
  );

  final int player1Score;
  final int player2Score;
  final ServingPlayer servingPlayer;

  Game({
    this.player1Score = 0,
    this.player2Score = 0,
    this.servingPlayer = ServingPlayer.player1,
    super.layout,
    super.modifiers,
  }) : super(schemaType: schemaName);

  factory Game.fromJson(Map<String, dynamic> json) => _$GameFromJson(json);

  bool get isOver =>
      (player1Score >= 11 || player2Score >= 11) &&
      (player1Score - player2Score).abs() >= 2;

  bool get player1Wins => isOver && player1Score > player2Score;
  bool get player2Wins => isOver && player2Score > player1Score;

  String get display => '$player1Score-$player2Score';
}

@JsonSerializable()
final class Score extends ContentItem {
  static const schemaName = 'wtt.score';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Score.fromJson,
    title: 'Score',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: ScoreLayout(),
    defaultLayoutDescriptor: ScoreLayout.typeDescriptor,
  );

  static final descriptor = ContentDescriptor.createDefault(
    schemaType: schemaName,
    title: 'Score',
  );

  final List<Game> games;

  @JsonKey(fromJson: winnerFromJson)
  final Participant? winner; // Can be Player or Team

  static Participant? winnerFromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    final type = json['_type'];

    return switch (type) {
      Player.schemaName => Player.fromJson(json),
      Team.schemaName => Team.fromJson(json),
      _ => null,
    };
  }

  Score({
    this.games = const [],
    this.winner,
    super.layout,
    super.modifiers,
  }) : super(schemaType: schemaName);

  factory Score.fromJson(Map<String, dynamic> json) => _$ScoreFromJson(json);

  int get gamesWonByPlayer1 => games.where((s) => s.player1Wins).length;
  int get gamesWonByPlayer2 => games.where((s) => s.player2Wins).length;

  String get display {
    return '$gamesWonByPlayer1 - $gamesWonByPlayer2';
  }
}
