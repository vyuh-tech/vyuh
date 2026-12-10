import 'package:flutter_test/flutter_test.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_telemetry_provider_sentry/vyuh_telemetry_provider_sentry.dart';

void main() {
  test(
    'telemetry level and context reach the in-memory Sentry boundary',
    () async {
      final transport = _MemoryTransport();
      final events = <SentryEvent>[];
      await Sentry.init((options) {
        options.dsn = 'https://fixture@example.invalid/1';
        options.transport = transport;
        options.beforeSend = (event, _) {
          events.add(event);
          return event;
        };
      });
      addTearDown(Sentry.close);
      final provider = SentryTelemetryProvider(
        config: SentryProviderConfig(dsn: ''),
      );

      await provider.reportMessage(
        'Synthetic telemetry',
        params: {'operation': 'local test'},
        level: LogLevel.warning,
      );
      expect(events.single.message?.formatted, 'Synthetic telemetry');
      expect(events.single.level, SentryLevel.warning);
      expect(events.single.contexts['vyuh.message'], {
        'operation': 'local test',
      });
      expect(transport.envelopes, hasLength(1));
    },
  );
}

class _MemoryTransport implements Transport {
  final envelopes = <SentryEnvelope>[];

  @override
  Future<SentryId?> send(SentryEnvelope envelope) async {
    envelopes.add(envelope);
    return const SentryId.empty();
  }
}
