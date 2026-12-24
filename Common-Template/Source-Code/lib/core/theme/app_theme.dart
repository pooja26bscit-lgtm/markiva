import 'package:material_ui/material_ui.dart';

class MarkivaColors {
  MarkivaColors._();

  // Light palette — warm archival parchment & terracotta bookplate
  static const Color lightBackground = Color(0xFFFAF6EE);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFF1E9DA);
  static const Color lightPrimary = Color(0xFF9C3D28);
  static const Color lightSecondary = Color(0xFFA67C2E);
  static const Color lightInk = Color(0xFF231B16);
  static const Color lightMutedInk = Color(0xFF6B5D52);
  static const Color lightOutline = Color(0xFFE0D4C1);

  // Dark palette — warm library walnut & luminous vermilion ribbon
  static const Color darkBackground = Color(0xFF171310);
  static const Color darkSurface = Color(0xFF221C18);
  static const Color darkSurfaceVariant = Color(0xFF2E2621);
  static const Color darkPrimary = Color(0xFFE07A5F);
  static const Color darkSecondary = Color(0xFFD9B26F);
  static const Color darkInk = Color(0xFFF2EAE0);
  static const Color darkMutedInk = Color(0xFFB5A798);
  static const Color darkOutline = Color(0xFF3E342C);
}

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: MarkivaColors.lightPrimary,
      brightness: Brightness.light,
      primary: MarkivaColors.lightPrimary,
      onPrimary: Colors.white,
      secondary: MarkivaColors.lightSecondary,
      onSecondary: Colors.white,
      surface: MarkivaColors.lightSurface,
      onSurface: MarkivaColors.lightInk,
      surfaceContainerHighest: MarkivaColors.lightSurfaceVariant,
      outlineVariant: MarkivaColors.lightOutline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: MarkivaColors.lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: MarkivaColors.lightBackground,
        foregroundColor: MarkivaColors.lightInk,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: MarkivaColors.lightInk,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: MarkivaColors.lightSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: MarkivaColors.lightOutline, width: 1),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: MarkivaColors.lightSurfaceVariant,
        selectedColor: MarkivaColors.lightPrimary.withValues(alpha: 0.14),
        labelStyle: const TextStyle(
          color: MarkivaColors.lightInk,
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
        ),
        side: const BorderSide(color: MarkivaColors.lightOutline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: MarkivaColors.lightSurface,
        indicatorColor: MarkivaColors.lightPrimary.withValues(alpha: 0.14),
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? MarkivaColors.lightPrimary
                : MarkivaColors.lightMutedInk,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected
                ? MarkivaColors.lightPrimary
                : MarkivaColors.lightMutedInk,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: MarkivaColors.lightSurface,
        hintStyle: const TextStyle(color: MarkivaColors.lightMutedInk),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: MarkivaColors.lightOutline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: MarkivaColors.lightOutline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              const BorderSide(color: MarkivaColors.lightPrimary, width: 1.5),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: MarkivaColors.lightOutline,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: MarkivaColors.lightInk,
        contentTextStyle: const TextStyle(color: MarkivaColors.lightBackground),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: MarkivaColors.darkPrimary,
      brightness: Brightness.dark,
      primary: MarkivaColors.darkPrimary,
      onPrimary: const Color(0xFF1F120E),
      secondary: MarkivaColors.darkSecondary,
      onSecondary: const Color(0xFF211A0C),
      surface: MarkivaColors.darkSurface,
      onSurface: MarkivaColors.darkInk,
      surfaceContainerHighest: MarkivaColors.darkSurfaceVariant,
      outlineVariant: MarkivaColors.darkOutline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: MarkivaColors.darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: MarkivaColors.darkBackground,
        foregroundColor: MarkivaColors.darkInk,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: MarkivaColors.darkInk,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: MarkivaColors.darkSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: MarkivaColors.darkOutline, width: 1),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: MarkivaColors.darkSurfaceVariant,
        selectedColor: MarkivaColors.darkPrimary.withValues(alpha: 0.2),
        labelStyle: const TextStyle(
          color: MarkivaColors.darkInk,
          fontSize: 12.5,
          fontWeight: FontWeight.w500,
        ),
        side: const BorderSide(color: MarkivaColors.darkOutline),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: MarkivaColors.darkSurface,
        indicatorColor: MarkivaColors.darkPrimary.withValues(alpha: 0.2),
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected
                ? MarkivaColors.darkPrimary
                : MarkivaColors.darkMutedInk,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected
                ? MarkivaColors.darkPrimary
                : MarkivaColors.darkMutedInk,
          );
        }),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: MarkivaColors.darkSurface,
        hintStyle: const TextStyle(color: MarkivaColors.darkMutedInk),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: MarkivaColors.darkOutline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: MarkivaColors.darkOutline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide:
              const BorderSide(color: MarkivaColors.darkPrimary, width: 1.5),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: MarkivaColors.darkOutline,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: MarkivaColors.darkInk,
        contentTextStyle: const TextStyle(color: MarkivaColors.darkBackground),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
