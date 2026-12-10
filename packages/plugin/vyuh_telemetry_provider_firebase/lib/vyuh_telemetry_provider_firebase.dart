library;

import 'dart:async';

import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_performance/firebase_performance.dart' as fb;
import 'package:flutter/foundation.dart';
import 'package:vyuh_core/vyuh_core.dart';

final class FirebaseTelemetryProvider implements TelemetryProvider {
  @override
  String get name => 'vyuh.plugin.telemetry.provider.firebase';

  @override
  String get title => 'Firebase Telemetry';

  @override
  String get description =>
      'Firebase Telemetry using using firebase_analytics, firebase_performance and firebase_crashlytics';

  FirebaseTelemetryProvider();

  @override
  Future<Trace> startTrace(String name, String operation,
      {LogLevel? level}) async {
    final trace = fb.FirebasePerformance.instance.newTrace('$name:$operation');

    return _FirebaseTrace(trace, level ?? LogLevel.info);
  }

  @override
  Future<void> dispose() {
    return Future.value();
  }

  @override
  Future<void> init() async {
    FlutterError.onError = (errorDetails) {
      FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    };

    // Pass all uncaught asynchronous errors that aren't handled by the Flutter framework to Crashlytics
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }

  @override
  Future<void> reportError(exception,
      {StackTrace? stackTrace,
      Map<String, dynamic>? params,
      bool fatal = false}) {
    return FirebaseCrashlytics.instance
        .recordError(exception, stackTrace, fatal: fatal);
  }

  @override
  Future<void> reportFlutterError(FlutterErrorDetails details,
          {bool fatal = false}) =>
      FirebaseCrashlytics.instance.recordFlutterError(details, fatal: fatal);

  @override
  Future<void> reportMessage(String message,
          {Map<String, dynamic>? params, LogLevel? level}) =>
      FirebaseCrashlytics.instance.log(message);
}

final class _FirebaseTrace extends Trace {
  final fb.Trace trace;
  final LogLevel level;

  _FirebaseTrace(this.trace, this.level) {
    unawaited(trace.start());
  }

  @override
  Map<String, String> getAttributes() => trace.getAttributes();

  @override
  int getMetric(String name) => trace.getMetric(name);

  @override
  void setAttributes(Map<String, String> attributes) {
    for (final entry in attributes.entries) {
      trace.putAttribute(entry.key, entry.value);
    }
  }

  @override
  void setMetric(String name, int value) => trace.setMetric(name, value);

  @override
  Future<void> stop() => trace.stop();

  @override
  Future<Trace> startChild(String name, String operation,
      {LogLevel? level}) async {
    final trace = fb.FirebasePerformance.instance.newTrace('$name:$operation');

    return _FirebaseTrace(trace, level ?? LogLevel.info);
  }
}
