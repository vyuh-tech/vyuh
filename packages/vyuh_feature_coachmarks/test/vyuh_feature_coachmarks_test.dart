import 'package:flutter_test/flutter_test.dart';
import 'package:vyuh_feature_coachmarks/modifier/coachmark_container_modifier.dart';
import 'package:vyuh_feature_coachmarks/modifier/coachmark_modifier.dart';
import 'package:vyuh_feature_coachmarks/store/coachmark_store.dart';

void main() {
  test('Studio modifier decodes ordered targets and start settings', () {
    final container = CoachMarkContainerModifier.fromJson({
      'targets': ['save', 'search'],
      'autoStart': false,
    });
    final prompt = CoachMarkModifier.fromJson({
      'title': 'Search',
      'description': 'Find a synthetic record',
      'targetKey': 'search',
    });

    expect(container.targets, ['save', 'search']);
    expect(container.autoStart, isFalse);
    expect(container.targets, contains(prompt.targetKey));
    expect(prompt.title, 'Search');
    expect(prompt.description, 'Find a synthetic record');
  });

  test('store rebuilds anchored targets in declared order', () {
    final store = CoachMarkStore();
    expect(store.isVisible, isFalse);
    store.setTargets(['search', 'save']);
    expect(store.targets.keys, ['search', 'save']);
    expect(store.targetsKeys, [store.targets['search'], store.targets['save']]);

    store.setTargets(['next']);
    expect(store.targets.keys, ['next']);
    store.show();
    expect(store.isVisible, isTrue);
  });
}
