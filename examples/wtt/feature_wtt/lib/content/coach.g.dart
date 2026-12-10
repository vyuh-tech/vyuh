// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coach.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Coach _$CoachFromJson(Map<String, dynamic> json) => Coach(
      id: json['_id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String?,
      photo: json['photo'] == null
          ? null
          : ImageReference.fromJson(json['photo'] as Map<String, dynamic>),
      country: json['country'] as String,
      biography: json['biography'] as String?,
      specialization: (json['specialization'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      achievements: (json['achievements'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      activePlayers: (json['activePlayers'] as List<dynamic>?)
          ?.map((e) => Player.fromJson(e as Map<String, dynamic>))
          .toList(),
      layout: typeFromFirstOfListJson(json['layout']),
      modifiers: ContentItem.modifierList(json['modifiers']),
    );
