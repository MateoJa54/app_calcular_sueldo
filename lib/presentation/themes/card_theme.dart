import 'package:flutter/material.dart';
import './color_schema.dart';

class CardThemeOwn {
  static final BoxDecoration mainCard = BoxDecoration(
    color: ColorSchema.surfaceColor,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(0.1),
        blurRadius: 20,
        offset: const Offset(0, 6),
      ),
    ],
  );

  static final BoxDecoration miniCard = BoxDecoration(
    color: ColorSchema.surfaceColor.withOpacity(0.4),
    borderRadius: BorderRadius.circular(16),
  );
}
