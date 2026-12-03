import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static const String sansFamily = 'sans-serif';
  static const String serifFamily = 'Georgia';

  static TextStyle displayGiant({Color color = Colors.white}) => TextStyle(
    fontFamily: sansFamily,
    fontSize: 96,
    fontWeight: FontWeight.w900,
    height: 0.88,
    letterSpacing: -3.5,
    color: color,
  );

  static TextStyle headlineSans({
    double size = 28,
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w700,
  }) => TextStyle(
    fontFamily: sansFamily,
    fontSize: size,
    fontWeight: weight,
    height: 1.18,
    letterSpacing: -0.6,
    color: color,
  );

  static TextStyle headlineSerifItalic({
    double size = 28,
    Color color = AppColors.ink,
  }) => TextStyle(
    fontFamily: serifFamily,
    fontSize: size,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
    height: 1.18,
    letterSpacing: -0.3,
    color: color,
  );

  static TextStyle titleMedium({Color color = AppColors.ink}) => TextStyle(
    fontFamily: sansFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: color,
  );

  static TextStyle body({
    double size = 14,
    Color color = AppColors.mutedText,
    FontWeight weight = FontWeight.w400,
  }) => TextStyle(
    fontFamily: sansFamily,
    fontSize: size,
    fontWeight: weight,
    height: 1.45,
    color: color,
  );

  static TextStyle label({
    double size = 13,
    Color color = AppColors.ink,
    FontWeight weight = FontWeight.w600,
  }) => TextStyle(
    fontFamily: sansFamily,
    fontSize: size,
    fontWeight: weight,
    height: 1.2,
    color: color,
  );
}
