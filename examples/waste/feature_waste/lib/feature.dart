import 'package:material_ui/material_ui.dart' show ThemeMode;
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart';

import 'routes.dart';
import 'theme.dart';

final feature = FeatureDescriptor(
  name: 'waste',
  title: 'Waste Management',
  description: 'A feature for managing waste and recycling',
  routes: () => routes,
  init: () async {
    vyuh.event.on<SystemReadyEvent>((event) {
      // Initialize any services or configurations here
      final themeService = vyuh.di.get<ThemeService>();
      themeService.setThemes({
        ThemeMode.light: WasteTheme.theme,
        ThemeMode.dark: WasteTheme.theme,
      });
    });
  },
  extensions: [
    ContentExtensionDescriptor(
      contents: [],
    ),
  ],
);
