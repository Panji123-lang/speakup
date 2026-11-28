import 'package:flutter/material.dart';

class AppTheme {
  static const Color navyDeep = Color(0xFF071226);
  static const Color navyMid = Color(0xFF0E2144);
  static const Color navyCard = Color(0xCC0D1E3C);
  static const Color navyBanner = Color(0xFF102A58);
  static const Color accentBlue = Color(0xFF2589FF);
  static const Color skyBlue = Color(0xFF7DD3FC);
  static const Color offWhite = Color(0xFFECEFF3);
  static const Color cardBorder = Color(0x66B8C7E0);
  static const Color inputFill = Color(0x995B6E8C);
  static const Color alertRed = Color(0xFFFF2E2E);

  static const TextStyle serifHeading = TextStyle(
    fontFamily: 'serif',
    color: Colors.white,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
  );

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: navyDeep,
      colorScheme: const ColorScheme.dark(
        primary: accentBlue,
        secondary: skyBlue,
        surface: navyMid,
        error: alertRed,
      ),
    );
  }
}
