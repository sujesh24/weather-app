import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DefaultColors {
  static const lightOrange = Color.fromARGB(255, 254, 175, 84);
  static const darkOrange = Color.fromARGB(255, 254, 135, 34);
  static const white = Colors.white;
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,

      textTheme: TextTheme(
        bodyMedium: GoogleFonts.poiretOne(color: Colors.black),
        bodyLarge: GoogleFonts.poppins(color: Colors.black),
      ),
    );
  }
}
