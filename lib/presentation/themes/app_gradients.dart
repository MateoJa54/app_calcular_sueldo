import 'package:flutter/material.dart';
import 'color_schema.dart';

class AppGradients {
  static BoxDecoration mainBackground = const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        ColorSchema.primaryColor,
        ColorSchema.secondaryColor,
      ],
    ),
  );
}
