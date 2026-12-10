import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_performance/firebase_performance.dart' as firebase;
import 'package:flutter_test/flutter_test.dart';
import 'package:vyuh_telemetry_provider_firebase/vyuh_telemetry_provider_firebase.dart';

void main() {
  test('reports messages and errors through a local SDK boundary', () async {
    final crashes = _Crashlytics();
    final provider = FirebaseTelemetryProvider(crashlytics: crashes);
    final error = StateError('synthetic');
    final stack = StackTrace.current;

    await provider.reportMessage('local message');
    await provider.reportError(error, stackTrace: stack, fatal: true);

    expect(crashes.messages, ['local message']);
    expect(crashes.errors, [(error, stack, true)]);
  });

  test(
    'attributes, metrics and child traces remain on the configured SDK',
    () async {
      final performance = _Performance();
      final provider = FirebaseTelemetryProvider(performance: performance);
      final trace = await provider.startTrace('test', 'read');
      trace.setAttributes({'source': 'synthetic'});
      trace.setMetric('rows', 2);

      expect(trace.getAttributes(), {'source': 'synthetic'});
      expect(trace.getMetric('rows'), 2);
      final child = await trace.startChild('format', 'record');
      await child.stop();
      await trace.stop();

      expect(performance.traces.keys, ['test:read', 'format:record']);
      for (final captured in performance.traces.values) {
        expect((captured.starts, captured.stops), (1, 1));
      }
    },
  );
}

class _Crashlytics extends Fake implements FirebaseCrashlytics {
  final messages = <String>[];
  final errors = <(Object, StackTrace?, bool)>[];

  @override
  Future<void> log(String message) async => messages.add(message);

  @override
  Future<void> recordError(
    dynamic exception,
    StackTrace? stack, {
    dynamic reason,
    Iterable<Object> information = const [],
    bool? printDetails,
    bool fatal = false,
  }) async => errors.add((exception as Object, stack, fatal));
}

class _Performance extends Fake implements firebase.FirebasePerformance {
  final traces = <String, _Trace>{};

  @override
  firebase.Trace newTrace(String name) => traces[name] = _Trace();
}

class _Trace extends Fake implements firebase.Trace {
  final _attributes = <String, String>{};
  final _metrics = <String, int>{};
  int starts = 0;
  int stops = 0;

  @override
  Future<void> start() async => starts++;

  @override
  Future<void> stop() async => stops++;

  @override
  Map<String, String> getAttributes() => Map.of(_attributes);

  @override
  void putAttribute(String name, String value) => _attributes[name] = value;

  @override
  void setMetric(String name, int value) => _metrics[name] = value;

  @override
  int getMetric(String name) => _metrics[name] ?? 0;
}
