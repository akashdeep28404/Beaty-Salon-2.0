import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart';
import 'theme/beauty_colors.dart';

void main() {
  runApp(const BeautySalonApp());
}

class BeautySalonApp extends StatelessWidget {
  const BeautySalonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beauty Salon 2.0',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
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
          error: Color(0xFFD32F2F),
        ),
        scaffoldBackgroundColor: BeautyColors.primaryBackground,
        textTheme: GoogleFonts.playfairDisplayTextTheme().copyWith(
          displayLarge: GoogleFonts.playfairDisplay(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: BeautyColors.deepCharcoal,
            letterSpacing: -0.5,
          ),
          displayMedium: GoogleFonts.playfairDisplay(
            fontSize: 28,
            fontWeight: FontWeight.w600,
            color: BeautyColors.deepCharcoal,
          ),
          headlineLarge: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: BeautyColors.deepCharcoal,
          ),
          headlineMedium: GoogleFonts.playfairDisplay(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: BeautyColors.deepCharcoal,
          ),
          titleLarge: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: BeautyColors.deepCharcoal,
          ),
          titleMedium: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: BeautyColors.warmGray,
          ),
          bodyLarge: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: BeautyColors.primaryText,
            height: 1.5,
          ),
          bodyMedium: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: BeautyColors.secondaryText,
            height: 1.4,
          ),
          bodySmall: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: BeautyColors.secondaryText,
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
          titleTextStyle: GoogleFonts.playfairDisplay(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: BeautyColors.deepCharcoal,
          ),
          iconTheme: const IconThemeData(
            color: BeautyColors.deepCharcoal,
            size: 24,
          ),
        ),
        cardTheme: CardThemeData(
          elevation: 8,
          shadowColor: BeautyColors.softShadow,
          color: BeautyColors.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: BeautyColors.roseGold,
            foregroundColor: BeautyColors.pearlWhite,
            elevation: 8,
            shadowColor: BeautyColors.softShadow,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            textStyle: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: BeautyColors.roseGold,
            side: const BorderSide(color: BeautyColors.roseGold, width: 2),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            textStyle: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: BeautyColors.pearlWhite,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: BeautyColors.dustyRose,
              width: 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: BeautyColors.dustyRose,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: BeautyColors.roseGold,
              width: 2,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(
              color: Color(0xFFD32F2F),
              width: 1,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
          hintStyle: GoogleFonts.poppins(
            color: BeautyColors.warmGray,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          labelStyle: GoogleFonts.poppins(
            color: BeautyColors.secondaryText,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: BeautyColors.pearlWhite,
          selectedItemColor: BeautyColors.roseGold,
          unselectedItemColor: BeautyColors.warmGray,
          type: BottomNavigationBarType.fixed,
          elevation: 20,
          selectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 12,
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 12,
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: BeautyColors.goldAccent,
          foregroundColor: BeautyColors.pearlWhite,
          elevation: 12,
          shape: CircleBorder(),
        ),
        dividerTheme: const DividerThemeData(
          color: BeautyColors.dustyRose,
          thickness: 1,
          space: 20,
        ),
        chipTheme: ChipThemeData(
          backgroundColor: BeautyColors.champagne,
          labelStyle: GoogleFonts.poppins(
            color: BeautyColors.deepCharcoal,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: const SplashScreen(),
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

