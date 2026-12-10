import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../layouts/umpire_layout.dart';

part 'umpire.g.dart';

@JsonSerializable()
final class Umpire extends ContentItem {
  static const schemaName = 'wtt.umpire';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Umpire.fromJson,
    title: 'Umpire',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: UmpireLayout(),
    defaultLayoutDescriptor: UmpireLayout.typeDescriptor,
  );

  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String? slug;
  final String country;
  final String? certification;
  final int? experience;
  final ImageReference? photo;
  final List<String>? languages;

  Umpire({
    required this.id,
    required this.name,
    this.slug,
    this.photo,
    required this.country,
    this.certification,
    this.experience,
    this.languages,
    super.layout,
    super.modifiers,
  }) : super(schemaType: schemaName);

  factory Umpire.fromJson(Map<String, dynamic> json) => _$UmpireFromJson(json);
}
