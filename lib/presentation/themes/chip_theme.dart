import 'package:flutter/material.dart';
import 'color_schema.dart';

class ChipThemeOwn {
  static BoxDecoration chip(bool selected) => BoxDecoration(
    shape: BoxShape.circle,
    color: selected
        ? ColorSchema.primaryColor
        : ColorSchema.surfaceColor.withOpacity(0.5),
  );
}
