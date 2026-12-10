library;

import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/widgets.dart';
import 'package:vyuh_core/vyuh_core.dart';

final class FirebaseAnalyticsProvider implements AnalyticsProvider {
  @override
  String get name => 'vyuh.plugin.analytics.provider.firebase';

  @override
  String get title => 'Firebase Analytics Provider';

  @override
  String get description =>
      'Analytics Provider for Firebase. Uses firebase_analytics.';

  final FirebaseAnalytics? _analytics;

  FirebaseAnalyticsProvider({FirebaseAnalytics? analytics})
    : _analytics = analytics;

  FirebaseAnalytics get _client => _analytics ?? FirebaseAnalytics.instance;

  @override
  Future<void> dispose() {
    return Future.value();
  }

  @override
  Future<void> init() async {
    return Future.value();
  }

  @override
  Future<void> reportEvent(String name, {Map<String, dynamic>? params}) {
    final validParams = params == null
        ? null
        : <String, Object>{
            for (final entry in params.entries)
              if (entry.value != null) entry.key: entry.value as Object,
          };

    return _client.logEvent(name: name, parameters: validParams);
  }

  @override
  Future<void> identifyUser(
    String userId, {
    Map<String, dynamic>? traits,
  }) async {}

  @override
  List<NavigatorObserver> get observers => [
    FirebaseAnalyticsObserver(analytics: _client),
  ];

  @override
  Future<void> resetUser() async {}
}
