import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../layouts/coach_layout.dart';
import 'player.dart';

part 'coach.g.dart';

@JsonSerializable()
final class Coach extends ContentItem {
  static const schemaName = 'wtt.coach';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Coach.fromJson,
    title: 'Coach',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: CoachLayout(),
    defaultLayoutDescriptor: CoachLayout.typeDescriptor,
  );

  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String? slug;
  final String country;
  final String? biography;
  final ImageReference? photo;
  final List<String>? specialization;
  final List<String>? achievements;
  final List<Player>? activePlayers;

  Coach({
    required this.id,
    required this.name,
    this.slug,
    this.photo,
    required this.country,
    this.biography,
    this.specialization,
    this.achievements,
    this.activePlayers,
    super.layout,
    super.modifiers,
  }) : super(schemaType: schemaName);

  factory Coach.fromJson(Map<String, dynamic> json) => _$CoachFromJson(json);
}
