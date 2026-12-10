import 'package:material_ui/material_ui.dart';

class WasteTheme {
  static const _primaryGreen = Color(0xFF2E7D32); // Dark eco-green
  static const _accentGreen = Color(0xFF81C784); // Light eco-green
  static const _containerGreen =
      Color(0xFFF1F8E9); // Very light eco-green for container
  static const _surfaceColor = Color(0xFFFFFFFF); // White
  static const _errorColor = Color(0xFFD32F2F); // Red

  static ThemeData get theme => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.light(
          primary: _primaryGreen,
          secondary: _accentGreen,
          primaryContainer: _containerGreen,
          surface: _surfaceColor,
          error: _errorColor,
          onPrimary: Colors.white,
          onSecondary: Colors.black87,
          onPrimaryContainer: Colors.black87,
          onSurface: Colors.black87,
          onError: Colors.white,
        ),
        scaffoldBackgroundColor: _containerGreen,
        appBarTheme: const AppBarTheme(
          backgroundColor: _primaryGreen,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: _surfaceColor,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            color: _primaryGreen,
            fontWeight: FontWeight.bold,
          ),
          titleLarge: TextStyle(
            color: _primaryGreen,
            fontWeight: FontWeight.bold,
          ),
          titleMedium: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w500,
          ),
          bodyLarge: TextStyle(color: Colors.black87),
          bodyMedium: TextStyle(color: Colors.black87),
        ),
        iconTheme: const IconThemeData(
          color: _primaryGreen,
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: _primaryGreen,
        ),
        tabBarTheme: const TabBarThemeData(
          labelColor: Colors.white,
          unselectedLabelColor: Colors.black87,
          indicatorColor: _primaryGreen,
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          labelStyle: TextStyle(
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.normal,
          ),
        ),
      );
}
