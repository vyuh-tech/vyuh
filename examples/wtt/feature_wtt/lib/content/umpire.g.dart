// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'umpire.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Umpire _$UmpireFromJson(Map<String, dynamic> json) => Umpire(
      id: json['_id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String?,
      photo: json['photo'] == null
          ? null
          : ImageReference.fromJson(json['photo'] as Map<String, dynamic>),
      country: json['country'] as String,
      certification: json['certification'] as String?,
      experience: (json['experience'] as num?)?.toInt(),
      languages: (json['languages'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      layout: typeFromFirstOfListJson(json['layout']),
      modifiers: ContentItem.modifierList(json['modifiers']),
    );
