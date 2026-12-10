library;

import 'package:flutter/material.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:vyuh_core/vyuh_core.dart';

final class SentryProviderConfig {
  final String dsn;
  final double? sampleRate;
  final String? environment;
  final int maxCacheItems;
  final String? release;

  SentryProviderConfig({
    required this.dsn,
    this.sampleRate = 1.0,
    this.environment = 'production',
    this.maxCacheItems = 30,
    this.release,
  });
}

final class SentryTelemetryProvider implements TelemetryProvider {
  final SentryProviderConfig config;

  @override
  String get name => 'vyuh.analytics.provider.sentry';

  @override
  String get title => 'Sentry Analytics Provider';

  @override
  String get description => 'Analytics Provider for Sentry.io';

  SentryTelemetryProvider({required this.config});

  @override
  Future<void> dispose() async {}

  @override
  Future<void> init() async {
    await SentryFlutter.init(
      (options) => options
        ..dsn = config.dsn
        ..environment = config.environment
        ..tracesSampleRate = config.sampleRate
        ..maxCacheItems = config.maxCacheItems
        ..release = config.release,
    );
  }

  @override
  Future<Trace> startTrace(String name, String operation,
      {LogLevel? level}) async {
    final span = Sentry.startTransaction(name, operation);
    return _SentryTrace(span);
  }

  @override
  Future<void> reportError(exception,
          {StackTrace? stackTrace,
          Map<String, dynamic>? params,
          LogLevel? level,
          bool fatal = false}) =>
      Sentry.captureException(exception, stackTrace: stackTrace,
          withScope: (scope) {
        scope.setContexts('vyuh.error', params);
      });

  @override
  Future<void> reportFlutterError(FlutterErrorDetails details,
          {bool fatal = false}) =>
      Sentry.captureException(details.exception, stackTrace: details.stack,
          withScope: (scope) {
        scope.setContexts('vyuh.flutter.error', {
          'library': details.library,
          'context': details.context?.toString(),
          'silent': details.silent,
          'stack': details.stack,
        });
      });

  @override
  Future<void> reportMessage(String message,
          {Map<String, dynamic>? params, LogLevel? level}) =>
      Sentry.captureMessage(message,
          level: level?.toSentryLevel(),
          withScope: (scope) => scope.setContexts('vyuh.message', params));
}

extension on LogLevel {
  SentryLevel toSentryLevel() {
    return switch (this) {
      LogLevel.error => SentryLevel.error,
      LogLevel.warning => SentryLevel.warning,
      LogLevel.info => SentryLevel.info,
      LogLevel.debug => SentryLevel.debug,
      LogLevel.trace => SentryLevel.debug,
      LogLevel.fatal => SentryLevel.error,
    };
  }
}

final class _SentryTrace implements Trace {
  final ISentrySpan span;

  _SentryTrace(this.span);

  @override
  Map<String, String> getAttributes() {
    return {};
  }

  @override
  int getMetric(String name) {
    return 0;
  }

  @override
  void setAttributes(Map<String, String> attributes) {
    for (final entry in attributes.entries) {
      span.setData(entry.key, entry.value);
    }
  }

  @override
  void setMetric(String name, int value) {
    span.setMeasurement(name, value);
  }

  @override
  Future<void> stop() async => span.finish();

  @override
  Future<Trace> startChild(String name, String operation, {LogLevel? level}) {
    final child = span.startChild('$name:$operation');
    return Future.value(_SentryTrace(child));
  }
}
