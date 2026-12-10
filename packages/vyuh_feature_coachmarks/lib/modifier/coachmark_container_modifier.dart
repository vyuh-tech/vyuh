import 'package:flutter/widgets.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:showcaseview/showcaseview.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../store/coachmark_store.dart';

part 'coachmark_container_modifier.g.dart';

@JsonSerializable()
class CoachMarkContainerModifier extends ContentModifierConfiguration {
  static const schemaName = 'modifier.coachmark.container';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    title: 'Coach Mark Container Modifier',
    fromJson: CoachMarkContainerModifier.fromJson,
  );

  final List<String> targets;
  final bool autoStart;

  CoachMarkContainerModifier({
    required this.targets,
    this.autoStart = true,
  }) : super(schemaType: schemaName);

  @override
  Widget build(BuildContext context, Widget child, ContentItem content) {
    return ShowCaseWidget(
      enableAutoScroll: true,
      builder: (context) {
        return _CoachMarkContainer(
          targets: targets,
          autoStart: autoStart,
          child: child,
        );
      },
    );
  }

  factory CoachMarkContainerModifier.fromJson(Map<String, dynamic> json) =>
      _$CoachMarkContainerModifierFromJson(json);
}

class _CoachMarkContainer extends StatefulWidget {
  final List<String> targets;
  final bool autoStart;
  final Widget child;

  const _CoachMarkContainer({
    required this.targets,
    required this.autoStart,
    required this.child,
  });

  @override
  State<_CoachMarkContainer> createState() => _CoachMarkContainerState();
}

class _CoachMarkContainerState extends State<_CoachMarkContainer> {
  late final store = vyuh.di.get<CoachMarkStore>();

  @override
  void initState() {
    super.initState();

    if (widget.autoStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        startCoachMarks();
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final store = CoachMarkStore();
    context.di.register(store);

    store.setTargets(widget.targets);
  }

  void startCoachMarks() {
    final store = context.di.get<CoachMarkStore>();
    ShowCaseWidget.of(context).startShowCase(store.targetsKeys);
    store.show();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
