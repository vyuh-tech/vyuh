// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'score.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Game _$GameFromJson(Map<String, dynamic> json) => Game(
      player1Score: (json['player1Score'] as num?)?.toInt() ?? 0,
      player2Score: (json['player2Score'] as num?)?.toInt() ?? 0,
      servingPlayer:
          $enumDecodeNullable(_$ServingPlayerEnumMap, json['servingPlayer']) ??
              ServingPlayer.player1,
      layout: typeFromFirstOfListJson(json['layout']),
      modifiers: ContentItem.modifierList(json['modifiers']),
    );

const _$ServingPlayerEnumMap = {
  ServingPlayer.player1: 'player1',
  ServingPlayer.player2: 'player2',
};

Score _$ScoreFromJson(Map<String, dynamic> json) => Score(
      games: (json['games'] as List<dynamic>?)
              ?.map((e) => Game.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      winner: Score.winnerFromJson(json['winner'] as Map<String, dynamic>?),
      layout: typeFromFirstOfListJson(json['layout']),
      modifiers: ContentItem.modifierList(json['modifiers']),
    );
