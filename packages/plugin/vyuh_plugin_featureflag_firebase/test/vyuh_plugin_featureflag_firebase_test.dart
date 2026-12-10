import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vyuh_plugin_featureflag_firebase/vyuh_plugin_featureflag_firebase.dart';

void main() {
  test(
    'uses local flag values and caller fallbacks without Firebase init',
    () async {
      final client = _RemoteConfig();
      final flags = FirebaseFeatureFlagPlugin(
        remoteConfig: client,
        settings: RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 2),
          minimumFetchInterval: const Duration(minutes: 1),
        ),
      );

      expect(await flags.getBool('enabled'), isTrue);
      expect(await flags.getInt('missing', defaultValue: 3), 3);
      expect(
        await flags.getString('empty', defaultValue: 'fallback'),
        'fallback',
      );
      expect(await flags.getJson('json'), {'variant': 'local'});
      expect(await flags.getJson('invalid', defaultValue: {'local': true}), {
        'local': true,
      });
      await flags.refresh();
      expect(client.refreshes, 1);
    },
  );
}

class _RemoteConfig extends Fake implements FirebaseRemoteConfig {
  int refreshes = 0;

  @override
  bool getBool(String key) => key == 'enabled';

  @override
  int getInt(String key) => throw StateError('unknown flag: $key');

  @override
  String getString(String key) => switch (key) {
    'json' => '{"variant":"local"}',
    'invalid' => 'not json',
    _ => '',
  };

  @override
  Future<bool> fetchAndActivate() async {
    refreshes++;
    return true;
  }
}
