import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../layouts/player_layout.dart';
import 'coach.dart';
import 'team.dart';

part 'player.g.dart';

@JsonSerializable()
final class PlayerEquipment {
  final String? blade;
  final String? forehandRubber;
  final String? backhandRubber;

  const PlayerEquipment({
    this.blade,
    this.forehandRubber,
    this.backhandRubber,
  });

  factory PlayerEquipment.fromJson(Map<String, dynamic> json) =>
      _$PlayerEquipmentFromJson(json);
}

@JsonSerializable()
final class PlayerSocialMedia {
  final String? instagram;
  final String? twitter;
  final String? facebook;

  const PlayerSocialMedia({
    this.instagram,
    this.twitter,
    this.facebook,
  });

  factory PlayerSocialMedia.fromJson(Map<String, dynamic> json) =>
      _$PlayerSocialMediaFromJson(json);
}

abstract base class Participant extends ContentItem {
  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String country;
  final ImageReference? photo;
  final int? ranking;

  Participant({
    required super.schemaType,
    required this.id,
    required this.name,
    required this.country,
    this.photo,
    this.ranking,
    super.layout,
    super.modifiers,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return switch (json['_type']) {
      Player.schemaName => Player.fromJson(json),
      _ => Team.fromJson(json),
    };
  }
}

/// Gender
enum Gender {
  /// Male
  male,

  /// Female
  female,

  /// Other
  other,
}

@JsonSerializable()
final class Player extends Participant {
  static const schemaName = 'wtt.player';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Player.fromJson,
    title: 'Player',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: PlayerLayout(),
    defaultLayoutDescriptor: PlayerLayout.typeDescriptor,
  );

  static final descriptor = ContentDescriptor.createDefault(
    schemaType: schemaName,
    title: 'Player',
  );

  final String? slug;
  final DateTime? dateOfBirth;
  final String? playingStyle;
  final String? handedness;
  final String? biography;
  final PlayerEquipment? equipment;
  final List<String>? achievements;
  final Coach? coach;
  final PlayerSocialMedia? socialMedia;
  final Gender? gender;

  Player({
    required super.id,
    required super.name,
    this.slug,
    required super.country,
    this.gender,
    super.photo,
    super.ranking,
    this.dateOfBirth,
    this.playingStyle,
    this.handedness,
    this.biography,
    this.equipment,
    this.achievements,
    this.coach,
    this.socialMedia,
    super.layout,
    super.modifiers,
  }) : super(schemaType: schemaName);

  factory Player.fromJson(Map<String, dynamic> json) => _$PlayerFromJson(json);
}
