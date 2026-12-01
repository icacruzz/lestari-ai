import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PeduliLingkunganApp());
}

class PeduliLingkunganApp extends StatelessWidget {
  const PeduliLingkunganApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Primary palette matching PRD 3.1
    const primaryColor = Color(0xFF1B4332);
    const accentColor = Color(0xFF40916C);
    const backgroundColor = Color(0xFFF4F9F6);

    return MaterialApp(
      title: 'LestariAI — Edisi Neglasari Bersih',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: backgroundColor,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryColor,
          primary: primaryColor,
          secondary: accentColor,
          background: backgroundColor,
        ),
        textTheme: GoogleFonts.interTextTheme(
          Theme.of(context).textTheme,
        ),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
        ),
      ),
      home: const MainScreen(),
    );
  }
}
