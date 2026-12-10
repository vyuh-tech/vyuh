library;

import 'dart:async';
import 'dart:convert';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:vyuh_core/vyuh_core.dart';

final class FirebaseFeatureFlagPlugin
    extends FeatureFlagPlugin<RemoteConfigSettings, dynamic> {
  final FirebaseRemoteConfig? _remoteConfig;

  FirebaseFeatureFlagPlugin({
    required super.settings,
    FirebaseRemoteConfig? remoteConfig,
  }) : _remoteConfig = remoteConfig,
       super(
         name: 'vyuh.plugin.featureflag.firebase',
         title: 'Firebase Feature Flag Plugin',
       );

  FirebaseRemoteConfig get _client =>
      _remoteConfig ?? FirebaseRemoteConfig.instance;

  @override
  Future<bool> getBool(String featureName, {bool defaultValue = false}) async {
    try {
      return _client.getBool(featureName);
    } catch (e) {
      return defaultValue;
    }
  }

  @override
  Future<double> getDouble(
    String featureName, {
    double defaultValue = 0.0,
  }) async {
    try {
      return _client.getDouble(featureName);
    } catch (e) {
      return defaultValue;
    }
  }

  @override
  Future<int> getInt(String featureName, {int defaultValue = 0}) async {
    try {
      return _client.getInt(featureName);
    } catch (e) {
      return defaultValue;
    }
  }

  @override
  Future<Map<String, dynamic>> getJson(
    String featureName, {
    Map<String, dynamic> defaultValue = const {},
  }) async {
    try {
      final value = _client.getString(featureName);
      return jsonDecode(value);
    } catch (e) {
      return defaultValue;
    }
  }

  @override
  Future<String> getString(
    String featureName, {
    String defaultValue = '',
  }) async {
    try {
      final value = _client.getString(featureName);
      if (value.isEmpty) {
        return defaultValue;
      }

      return value;
    } catch (e) {
      return defaultValue;
    }
  }

  @override
  Future<void> init() async {
    try {
      await _client.setConfigSettings(settings);
      unawaited(_client.fetchAndActivate());

      // onConfigUpdated is not supported on Web
      if (kIsWeb == false) {
        _client.onConfigUpdated.listen((data) {
          unawaited(_client.fetchAndActivate());
        });
      }
    } catch (error, stackTrace) {
      vyuh.telemetry.reportError(error, stackTrace: stackTrace);
    }
  }

  @override
  Future<void> dispose() {
    return Future.value();
  }

  @override
  Future<void> refresh() {
    return _client.fetchAndActivate();
  }

  @override
  Future<void> setDefaults(Map<String, dynamic> defaults) {
    return _client.setDefaults(defaults);
  }

  @override
  Future<void> updateContext(dynamic context) {
    return Future.value();
  }
}
