// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'player.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlayerEquipment _$PlayerEquipmentFromJson(Map<String, dynamic> json) =>
    PlayerEquipment(
      blade: json['blade'] as String?,
      forehandRubber: json['forehandRubber'] as String?,
      backhandRubber: json['backhandRubber'] as String?,
    );

PlayerSocialMedia _$PlayerSocialMediaFromJson(Map<String, dynamic> json) =>
    PlayerSocialMedia(
      instagram: json['instagram'] as String?,
      twitter: json['twitter'] as String?,
      facebook: json['facebook'] as String?,
    );

Player _$PlayerFromJson(Map<String, dynamic> json) => Player(
      id: json['_id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String?,
      country: json['country'] as String,
      gender: $enumDecodeNullable(_$GenderEnumMap, json['gender']),
      photo: json['photo'] == null
          ? null
          : ImageReference.fromJson(json['photo'] as Map<String, dynamic>),
      ranking: (json['ranking'] as num?)?.toInt(),
      dateOfBirth: json['dateOfBirth'] == null
          ? null
          : DateTime.parse(json['dateOfBirth'] as String),
      playingStyle: json['playingStyle'] as String?,
      handedness: json['handedness'] as String?,
      biography: json['biography'] as String?,
      equipment: json['equipment'] == null
          ? null
          : PlayerEquipment.fromJson(json['equipment'] as Map<String, dynamic>),
      achievements: (json['achievements'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      coach: json['coach'] == null
          ? null
          : Coach.fromJson(json['coach'] as Map<String, dynamic>),
      socialMedia: json['socialMedia'] == null
          ? null
          : PlayerSocialMedia.fromJson(
              json['socialMedia'] as Map<String, dynamic>),
      layout: typeFromFirstOfListJson(json['layout']),
      modifiers: ContentItem.modifierList(json['modifiers']),
    );

const _$GenderEnumMap = {
  Gender.male: 'male',
  Gender.female: 'female',
  Gender.other: 'other',
};
