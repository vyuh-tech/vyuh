import 'package:flutter/widgets.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../store/coachmark_store.dart';

part 'coachmark_modifier.g.dart';

@JsonSerializable()
class CoachMarkModifier extends ContentModifierConfiguration {
  static const schemaName = 'modifier.coachmark';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    title: 'Coach Mark Modifier',
    fromJson: CoachMarkModifier.fromJson,
  );

  final String title;
  final String description;
  final String targetKey;

  CoachMarkModifier({
    required this.title,
    required this.description,
    required this.targetKey,
  }) : super(schemaType: schemaName);

  @override
  Widget build(BuildContext context, Widget child, ContentItem content) {
    final store = context.di.get<CoachMarkStore>();
    final key = store.targets[targetKey]!;

    return Showcase(
      key: key,
      title: title,
      description: description,
      child: child,
    );
  }

  factory CoachMarkModifier.fromJson(Map<String, dynamic> json) =>
      _$CoachMarkModifierFromJson(json);
}
