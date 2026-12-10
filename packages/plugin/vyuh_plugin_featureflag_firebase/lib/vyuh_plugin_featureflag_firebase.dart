library;

import 'dart:async';
import 'dart:convert';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:vyuh_core/vyuh_core.dart';

final class FirebaseFeatureFlagPlugin
    extends FeatureFlagPlugin<RemoteConfigSettings, dynamic> {
  FirebaseFeatureFlagPlugin({required super.settings})
      : super(
            name: 'vyuh.plugin.featureflag.firebase',
            title: 'Firebase Feature Flag Plugin');

  @override
  Future<bool> getBool(String featureName, {bool defaultValue = false}) async {
    try {
      return FirebaseRemoteConfig.instance.getBool(featureName);
    } catch (e) {
      return defaultValue;
    }
  }

  @override
  Future<double> getDouble(String featureName,
      {double defaultValue = 0.0}) async {
    try {
      return FirebaseRemoteConfig.instance.getDouble(featureName);
    } catch (e) {
      return defaultValue;
    }
  }

  @override
  Future<int> getInt(String featureName, {int defaultValue = 0}) async {
    try {
      return FirebaseRemoteConfig.instance.getInt(featureName);
    } catch (e) {
      return defaultValue;
    }
  }

  @override
  Future<Map<String, dynamic>> getJson(String featureName,
      {Map<String, dynamic> defaultValue = const {}}) async {
    try {
      final value = FirebaseRemoteConfig.instance.getString(featureName);
      return jsonDecode(value);
    } catch (e) {
      return defaultValue;
    }
  }

  @override
  Future<String> getString(String featureName,
      {String defaultValue = ''}) async {
    try {
      final value = FirebaseRemoteConfig.instance.getString(featureName);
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
      await FirebaseRemoteConfig.instance.setConfigSettings(settings);
      unawaited(FirebaseRemoteConfig.instance.fetchAndActivate());

      // onConfigUpdated is not supported on Web
      if (kIsWeb == false) {
        FirebaseRemoteConfig.instance.onConfigUpdated.listen((data) {
          unawaited(FirebaseRemoteConfig.instance.fetchAndActivate());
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
    return FirebaseRemoteConfig.instance.fetchAndActivate();
  }

  @override
  Future<void> setDefaults(Map<String, dynamic> defaults) {
    return FirebaseRemoteConfig.instance.setDefaults(defaults);
  }

  @override
  Future<void> updateContext(dynamic context) {
    return Future.value();
  }
}
