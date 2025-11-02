import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_screen.dart'; 

void main() {
  runApp(const MyApp());
}

class AppDarkColors {
  static const Color background = Color.fromARGB(255, 0, 0, 0); 
  static const Color card = Color.fromARGB(255, 255, 255, 255); 
  static const Color primaryButton = Color.fromARGB(255, 43, 37, 152);
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textGray = Color(0xFF9FA2B4);
}

class AppLightColors {
  static const Color background = Color(0xFFFFFFFF);
  static const Color card = Color(0xFFF2F2F7); 
  static const Color primaryButton = Color(0xFF6C63FF);
  static const Color textBlack = Color(0xFF000000);
  static const Color textGray = Color(0xFF8A8A8E);
}

ThemeData buildDarkTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppDarkColors.background,
    primaryColor: AppDarkColors.primaryButton,
    
    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme)
        .apply(bodyColor: AppDarkColors.textWhite),

    // Warna Card/Box
    cardColor: AppDarkColors.card,
    dividerColor: AppDarkColors.textGray.withOpacity(0.2),
    hintColor: AppDarkColors.textGray,

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppDarkColors.card,
      hintStyle: TextStyle(color: AppDarkColors.textGray.withOpacity(0.7)),
      prefixIconColor: AppDarkColors.textGray.withOpacity(0.7),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide.none,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppDarkColors.primaryButton,
        foregroundColor: AppDarkColors.textWhite,
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        textStyle: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppDarkColors.textWhite,
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        side: BorderSide(color: AppDarkColors.textGray.withOpacity(0.5)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        textStyle: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      ),
    ),
  );
}

ThemeData buildLightTheme() {
  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppLightColors.background,
    primaryColor: AppLightColors.primaryButton,

    textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme)
        .apply(bodyColor: AppLightColors.textBlack),

    cardColor: AppLightColors.card,
    dividerColor: AppLightColors.textGray.withOpacity(0.2),
    hintColor: AppLightColors.textGray,

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppLightColors.card,
      hintStyle: TextStyle(color: AppLightColors.textGray.withOpacity(0.7)),
      prefixIconColor: AppLightColors.textGray.withOpacity(0.7),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide.none,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppLightColors.primaryButton,
        foregroundColor: AppLightColors.background, 
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        textStyle: GoogleFonts.poppins(
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppLightColors.textBlack,
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        side: BorderSide(color: AppLightColors.textGray.withOpacity(0.5)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        textStyle: GoogleFonts.poppins(
          fontWeight: FontWeight.w500,
          fontSize: 15,
        ),
      ),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cinema App',
      debugShowCheckedModeBanner: false,
      theme: buildDarkTheme(), 
      home: const LoginScreen(),
    );
  }
}
