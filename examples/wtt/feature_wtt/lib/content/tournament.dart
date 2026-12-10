import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart';

import '../layouts/tournament_layout.dart';

part 'tournament.g.dart';

@JsonSerializable()
final class Tournament extends ContentItem {
  static const schemaName = 'wtt.tournament';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Tournament.fromJson,
    title: 'Tournament',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: TournamentLayout(),
    defaultLayoutDescriptor: TournamentLayout.typeDescriptor,
  );

  static final descriptor = ContentDescriptor.createDefault(
    schemaType: schemaName,
    title: 'Tournament',
  );

  @JsonKey(name: '_id')
  final String id;
  final String title;
  final PortableTextContent? description;

  @JsonKey(name: 'slug')
  final String? slug;

  final DateTime startDate;
  final DateTime endDate;
  final String venue;
  final String category;
  final ImageReference? image;

  Tournament({
    required this.id,
    required this.title,
    required this.slug,
    required this.startDate,
    required this.endDate,
    required this.venue,
    required this.category,
    this.description,
    this.image,
    super.layout,
    super.modifiers,
  }) : super(schemaType: schemaName);

  factory Tournament.fromJson(Map<String, dynamic> json) =>
      _$TournamentFromJson(json);
}
