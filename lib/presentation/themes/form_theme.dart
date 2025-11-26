import 'package:flutter/material.dart';
import 'color_schema.dart';

class FormTheme {
  static final InputDecorationTheme textFieldTemplate = InputDecorationTheme(
    filled: true,
    fillColor: ColorSchema.surfaceColor.withOpacity(0.6),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
    hintStyle: TextStyle(
      color: ColorSchema.onSurfaceColor.withOpacity(0.6),
      fontSize: 16,
    ),
    contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
    prefixIconColor: ColorSchema.primaryColor,
  );
}
