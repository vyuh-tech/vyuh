// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Match _$MatchFromJson(Map<String, dynamic> json) => Match(
      id: json['_id'] as String,
      matchType: $enumDecode(_$MatchTypeEnumMap, json['matchType']),
      tournament:
          Tournament.fromJson(json['tournament'] as Map<String, dynamic>),
      round: json['round'] as String,
      date: DateTime.parse(json['date'] as String),
      status: $enumDecode(_$MatchStatusEnumMap, json['status']),
      player1: json['player1'] == null
          ? null
          : Player.fromJson(json['player1'] as Map<String, dynamic>),
      player2: json['player2'] == null
          ? null
          : Player.fromJson(json['player2'] as Map<String, dynamic>),
      team1: json['team1'] == null
          ? null
          : Team.fromJson(json['team1'] as Map<String, dynamic>),
      team2: json['team2'] == null
          ? null
          : Team.fromJson(json['team2'] as Map<String, dynamic>),
      score: json['score'] == null
          ? null
          : Score.fromJson(json['score'] as Map<String, dynamic>),
      layout: typeFromFirstOfListJson(json['layout']),
      modifiers: ContentItem.modifierList(json['modifiers']),
    );

const _$MatchTypeEnumMap = {
  MatchType.singles: 'singles',
  MatchType.doubles: 'doubles',
};

const _$MatchStatusEnumMap = {
  MatchStatus.scheduled: 'scheduled',
  MatchStatus.ongoing: 'ongoing',
  MatchStatus.completed: 'completed',
  MatchStatus.postponed: 'postponed',
  MatchStatus.cancelled: 'cancelled',
};

LiveMatch _$LiveMatchFromJson(Map<String, dynamic> json) => LiveMatch(
      id: json['_id'] as String,
      status: $enumDecode(_$MatchStatusEnumMap, json['status']),
      score: json['score'] == null
          ? null
          : Score.fromJson(json['score'] as Map<String, dynamic>),
    );
