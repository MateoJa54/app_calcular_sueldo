import 'package:flutter/material.dart';
import './color_schema.dart';
import './button_theme.dart';
import './form_theme.dart';
import './typography_theme.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: ColorSchema.primaryColor,
      onPrimary: ColorSchema.onPrimaryColor,
      secondary: ColorSchema.secondaryColor,
      onSecondary: ColorSchema.onSecondaryColor,
      background: ColorSchema.backgroundColor,
      onBackground: ColorSchema.onBackgroundColor,
      surface: ColorSchema.surfaceColor,
      onSurface: ColorSchema.onSurfaceColor,
    ),
    elevatedButtonTheme: ButtonThemeOwn.primaryButton,
    inputDecorationTheme: FormTheme.textFieldTemplate,
    textTheme: TypographyTheme.textTheme,
    scaffoldBackgroundColor: ColorSchema.backgroundColor,
    fontFamily: 'Poppins',
  );
}
