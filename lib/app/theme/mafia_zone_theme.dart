import 'package:material_ui/material_ui.dart';

abstract final class MafiaZoneTheme {
  static const background = Color(0xFF090909);
  static const surface = Color(0xFF171717);
  static const elevated = Color(0xFF222222);
  static const red = Color(0xFFE32636);
  static const text = Color(0xFFF5F5F5);
  static const muted = Color(0xFF9A9A9A);

  static ThemeData get dark {
    final scheme = const ColorScheme.dark(
      primary: red,
      secondary: Color(0xFFFF5964),
      surface: surface,
      onSurface: text,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFF303030)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: red.withValues(alpha: 0.18),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => TextStyle(
            color: states.contains(WidgetState.selected) ? text : muted,
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
