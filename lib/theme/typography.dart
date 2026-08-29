import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextTheme vsTextTheme() {
  final base = GoogleFonts.interTextTheme();
  return base
      .copyWith(
    headlineLarge: GoogleFonts.inter(
        fontSize: 28, height: 1.42, fontWeight: FontWeight.w700),
    headlineMedium: GoogleFonts.inter(
        fontSize: 24, height: 1.42, fontWeight: FontWeight.w700),
    headlineSmall: GoogleFonts.inter(
        fontSize: 20, height: 1.40, fontWeight: FontWeight.w600),
    titleMedium: GoogleFonts.inter(
        fontSize: 16, height: 1.50, fontWeight: FontWeight.w600),
    bodyLarge: GoogleFonts.inter(fontSize: 18, height: 1.55),
    bodyMedium: GoogleFonts.inter(fontSize: 16, height: 1.50),
    labelLarge: GoogleFonts.inter(
        fontSize: 14, height: 1.43, fontWeight: FontWeight.w600),
    labelSmall: GoogleFonts.inter(
        fontSize: 12, height: 1.35, fontWeight: FontWeight.w500),
  )
      .apply(
    fontFamilyFallback: [GoogleFonts.notoSansDevanagari().fontFamily!],
  );
}
