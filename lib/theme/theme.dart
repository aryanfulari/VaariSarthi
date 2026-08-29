import 'package:flutter/material.dart';
import 'colors.dart';
import 'typography.dart';
import 'dimens.dart';

ThemeData vsThemeData() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: VsColors.cream,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: VsColors.terracotta,
      onPrimary: Colors.white,
      secondary: VsColors.forestGreen,
      onSecondary: Colors.white,
      error: VsColors.emergencyRed,
      onError: Colors.white,
      background: VsColors.cream,
      onBackground: VsColors.ink,
      surface: VsColors.surfaceWhite,
      onSurface: VsColors.ink,
      outline: VsColors.outline,
    ),
    textTheme: vsTextTheme(),
    cardTheme: CardThemeData(
      color: VsColors.surfaceWhite,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(VsDimens.cardRadius),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: VsColors.terracotta,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(VsDimens.buttonHeight),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(VsDimens.cardRadius),
        ),
        textStyle:
            vsTextTheme().bodyLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
    ),
  );
}
