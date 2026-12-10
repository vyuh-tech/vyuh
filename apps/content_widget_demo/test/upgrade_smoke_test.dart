import 'package:flutter_test/flutter_test.dart';
import 'package:vyuh_content_widget/vyuh_content_widget.dart';
import 'package:vyuh_core/vyuh_core.dart' show VyuhBinding;

import '../tool/upgrade_smoke.dart' show UpgradeSmokeApp, initFixtureContent;

void main() {
  setUp(initFixtureContent);
  tearDown(VyuhContentBinding.dispose);

  testWidgets('dashboard opens and returns from a rendered fixture document', (
    tester,
  ) async {
    await tester.runAsync(() => VyuhBinding.instance.widgetReady);
    await tester.pumpWidget(const UpgradeSmokeApp());
    await tester.pumpAndSettle();
    expect(find.text('Content-driven UI'), findsOneWidget);
    expect(find.text('Hello World'), findsOneWidget);

    await tester.tap(find.text('Hello World'));
    await tester.pump();
    await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    await tester.pumpAndSettle();
    expect(find.text('Synthetic upgrade smoke document'), findsOneWidget);
    expect(
      find.text('Loaded through the real content widget.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Content-driven UI'), findsOneWidget);
    expect(find.text('Synthetic upgrade smoke document'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
