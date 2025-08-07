import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Coloring {
  static const Color darkBlue = Color(0xFF0A0E21);
  static const Color goldenBrown = Color(0xFFB68D40);
  static const Color softGray = Color(0xFFF0F0F0);
  static const Color translucentDarkBlue = Color(0xAA0A0E21); // semi-transparent
}

class TextStyling {
  static TextStyle whiteheading = GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );

  static TextStyle whitesubheading = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static TextStyle whitebodyText = GoogleFonts.openSans(
    fontSize: 14,
    color: Colors.white,
  );

  static TextStyle whitesubbodyText = GoogleFonts.openSans(
    fontSize: 12,
    color: Colors.white,
  );

  static TextStyle brownheading = GoogleFonts.poppins(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Coloring.goldenBrown,
  );

  static TextStyle brownsubheading = GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: Coloring.goldenBrown,
  );


  static TextStyle blacksubheading = GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static TextStyle blackbodyText = GoogleFonts.openSans(
    fontSize: 14,
    color: Colors.white,
  );

/*
  static TextStyle caption = GoogleFonts.poppins(
    fontSize: 12,
    color: Colors.white,
  );

  static TextStyle buttonText = GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: Colors.white,
  );

 */
}
