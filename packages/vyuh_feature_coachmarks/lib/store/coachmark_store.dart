import 'package:flutter/widgets.dart';
import 'package:mobx/mobx.dart';

final class CoachMarkStore {
  final _visible = Observable(false);
  bool get isVisible => _visible.value;

  final targets = ObservableMap<String, GlobalKey>();
  List<GlobalKey> get targetsKeys => targets.values.toList();

  void setTargets(List<String> keys) {
    runInAction(() {
      targets.clear();
      for (var key in keys) {
        targets[key] = GlobalKey(debugLabel: key);
      }
    });
  }

  void show() {
    runInAction(() {
      _visible.value = true;
    });
  }
}
