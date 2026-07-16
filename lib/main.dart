import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';
import 'screens/crop_guide_screen.dart';
import 'screens/disease_screen.dart';
import 'screens/weather_screen.dart';
import 'screens/market_screen.dart';
import 'screens/calendar_screen.dart';
import 'screens/irrigation_screen.dart';

void main() {
  runApp(const FarmEaseApp());
}

class FarmEaseApp extends StatelessWidget {
  const FarmEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FarmEase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          brightness: Brightness.light,
        ).copyWith(
          primary: const Color(0xFF2E7D32),
          secondary: const Color(0xFF558B2F),
          tertiary: const Color(0xFFFF8F00),
          surface: const Color(0xFFF1F8E9),
        ),
        textTheme: GoogleFonts.outfitTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF1F8E9),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFF2E7D32),
          foregroundColor: Colors.white,
          elevation: 0,
          titleTextStyle: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2E7D32),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (ctx) => const HomeScreen(),
        '/crops': (ctx) => const CropGuideScreen(),
        '/diseases': (ctx) => const DiseaseScreen(),
        '/weather': (ctx) => const WeatherScreen(),
        '/market': (ctx) => const MarketScreen(),
        '/calendar': (ctx) => const CalendarScreen(),
        '/irrigation': (ctx) => const IrrigationScreen(),
      },
    );
  }
}
