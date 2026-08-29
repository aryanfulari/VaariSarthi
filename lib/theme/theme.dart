import 'package:flutter/material.dart';
import 'colors.dart';
import 'typography.dart';

final vsTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: VsColors.terracotta,
    primary: VsColors.terracotta,
    error: VsColors.emergencyRed,
    surface: VsColors.surfaceWhite,
  ),
  scaffoldBackgroundColor: VsColors.cream,
  textTheme: vsTextTheme(),
  useMaterial3: true,
);
