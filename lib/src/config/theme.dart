import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/colors.dart';

class Themes {
  ThemeData lightTheme(BuildContext context) {
    return ThemeData(
      scaffoldBackgroundColor: Colors.white,
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.amberAccent),
      appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          foregroundColor: Colors.black,
          iconTheme:
              IconThemeData(color: CustomColor.buttonBackground, size: 26),
          titleTextStyle: GoogleFonts.outfit(
            textStyle: const TextStyle(
                fontWeight: FontWeight.w600, color: Colors.black, fontSize: 20),
          )),
      textTheme: GoogleFonts.outfitTextTheme(
          Theme.of(context).textTheme.apply(bodyColor: Colors.black)),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          backgroundColor: CustomColor.buttonBackground,
        ),
      ),
    );
  }
}
