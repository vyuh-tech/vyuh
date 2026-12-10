import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../layouts/team_layout.dart';
import 'player.dart';

part 'team.g.dart';

@JsonSerializable()
final class Team extends Participant {
  static const schemaName = 'wtt.team';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Team.fromJson,
    title: 'Team',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: TeamLayout(),
    defaultLayoutDescriptor: TeamLayout.typeDescriptor,
  );

  static final descriptor = ContentDescriptor.createDefault(
    schemaType: schemaName,
    title: 'Team',
  );

  final Player player1;
  final Player player2;

  Team({
    required super.id,
    required super.name,
    required this.player1,
    required this.player2,
    required super.country,
    super.layout,
    super.modifiers,
  }) : super(schemaType: schemaName);

  factory Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);
}
