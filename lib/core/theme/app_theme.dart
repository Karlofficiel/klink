import 'package:flutter/material.dart';

class KColors {
  static const Color navy = Color(0xFF06153B);
  static const Color purple = Color(0xFF6A3DE8);
  static const Color blue = Color(0xFF3B5AF5);
  static const Color cyan = Color(0xFF22C1E8);
  static const LinearGradient gradient = LinearGradient(
    colors: <Color>[purple, blue, cyan],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}

class AppTheme {
  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final bool dark = brightness == Brightness.dark;
    final ThemeData base = dark
        ? ThemeData.dark(useMaterial3: true)
        : ThemeData.light(useMaterial3: true);

    return base.copyWith(
      scaffoldBackgroundColor: Colors.transparent,
      colorScheme: ColorScheme.fromSeed(
        seedColor: KColors.purple,
        brightness: brightness,
      ),
      textTheme: base.textTheme.apply(
        bodyColor: dark ? Colors.white : KColors.navy,
        displayColor: dark ? Colors.white : KColors.navy,
      ),
      cardColor: dark
          ? const Color(0xEE182235)
          : Colors.white.withOpacity(0.88),
      dividerColor: dark
          ? const Color(0xFF39465F)
          : const Color(0xFFDDE4EF),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: dark
            ? const Color(0xEE182235)
            : const Color(0xF4F8FAFF),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: BorderSide(
            color: dark
                ? const Color(0xFF3D4A67)
                : const Color(0xFFD7E1F1),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(22),
          borderSide: const BorderSide(color: KColors.cyan, width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: KColors.purple.withOpacity(0.14),
      ),
    );
  }
}
