import 'package:flutter/material.dart';

class BeautyColors {
  // Primary Beauty Palette
  static const Color roseGold = Color(0xFFE8B4B8);
  static const Color champagne = Color(0xFFF7E7CE);
  static const Color blushPink = Color(0xFFFFB6C1);
  static const Color softLavender = Color(0xFFE6E6FA);
  static const Color pearlWhite = Color(0xFFFFFDF5);
  static const Color dustyRose = Color(0xFFD4A5A5);
  
  // Accent Colors
  static const Color goldAccent = Color(0xFFDAA520);
  static const Color silverAccent = Color(0xFFC0C0C0);
  static const Color rosyBrown = Color(0xFFBC8F8F);
  static const Color mintCream = Color(0xFFF5FFFA);
  
  // Neutral Tones
  static const Color warmGray = Color(0xFF8B7D6B);
  static const Color softBeige = Color(0xFFF5F5DC);
  static const Color deepCharcoal = Color(0xFF36454F);
  
  // Gradients
  static const Gradient roseGoldGradient = LinearGradient(
    colors: [roseGold, champagne],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const Gradient sunsetGradient = LinearGradient(
    colors: [blushPink, softLavender],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static const Gradient elegantGradient = LinearGradient(
    colors: [pearlWhite, dustyRose, roseGold],
    stops: [0.0, 0.5, 1.0],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const Gradient shimmerGradient = LinearGradient(
    colors: [
      Color(0xFFFFE4E1),
      Color(0xFFFFF0F5),
      Color(0xFFFFE4E1),
    ],
    stops: [0.0, 0.5, 1.0],
  );
  
  // Shadow Colors
  static const Color softShadow = Color(0x1A000000);
  static const Color elegantShadow = Color(0x0D000000);
  
  // Text Colors
  static const Color primaryText = deepCharcoal;
  static const Color secondaryText = warmGray;
  static const Color lightText = pearlWhite;
  
  // Background Colors
  static const Color primaryBackground = pearlWhite;
  static const Color cardBackground = Color(0xFFFFFAF0);
  static const Color surfaceBackground = Color(0xFFFDF5E6);
}

class BeautyTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      primarySwatch: _createMaterialColor(BeautyColors.roseGold),
      colorScheme: const ColorScheme.light(
        primary: BeautyColors.roseGold,
        secondary: BeautyColors.goldAccent,
        background: BeautyColors.primaryBackground,
        surface: BeautyColors.cardBackground,
        onPrimary: BeautyColors.pearlWhite,
        onSecondary: BeautyColors.deepCharcoal,
        onBackground: BeautyColors.primaryText,
        onSurface: BeautyColors.primaryText,
      ),
      scaffoldBackgroundColor: BeautyColors.primaryBackground,
      fontFamily: 'Playfair Display',
    );
  }
  
  static MaterialColor _createMaterialColor(Color color) {
    List strengths = <double>[.05];
    Map<int, Color> swatch = <int, Color>{};
    final int r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (final double strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }
}