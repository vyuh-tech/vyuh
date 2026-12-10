import 'package:feature_waste/routes.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('settings deep link opens and changes local pickup preference', (
    tester,
  ) async {
    final router = GoRouter(initialLocation: '/waste/settings', routes: routes);
    addTearDown(router.dispose);
    // Keep this routing/interaction test independent of optional shader assets.
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        theme: ThemeData(splashFactory: NoSplash.splashFactory),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Preferred Pickup Time'), findsOneWidget);
    expect(find.text('Morning'), findsOneWidget);
    await tester.tap(find.text('Preferred Pickup Time'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Afternoon (12 PM - 4 PM)'));
    await tester.pumpAndSettle();
    expect(find.text('Afternoon'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
