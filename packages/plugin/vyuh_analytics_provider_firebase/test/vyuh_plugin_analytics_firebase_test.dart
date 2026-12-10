import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vyuh_analytics_provider_firebase/vyuh_analytics_provider_firebase.dart';

void main() {
  test(
    'forwards an analytics event without mutating an immutable payload',
    () async {
      final client = _Analytics();
      final provider = FirebaseAnalyticsProvider(analytics: client);
      const payload = <String, dynamic>{
        'count': 2,
        'label': 'demo',
        'unset': null,
      };
      await provider.reportEvent('sample_view', params: payload);
      await provider.reportEvent('sample_close');

      expect(client.events.map((event) => event.$1), [
        'sample_view',
        'sample_close',
      ]);
      expect(client.events.first.$2, {'count': 2, 'label': 'demo'});
      expect(client.events.last.$2, isNull);
      expect(payload, containsPair('unset', null));
      expect(provider.observers, hasLength(1));
    },
  );
}

class _Analytics extends Fake implements FirebaseAnalytics {
  final events = <(String, Map<String, Object>?)>[];

  @override
  Future<void> logEvent({
    required String name,
    Map<String, Object>? parameters,
    List<AnalyticsEventItem>? items,
    AnalyticsCallOptions? callOptions,
  }) async => events.add((name, parameters));
}
