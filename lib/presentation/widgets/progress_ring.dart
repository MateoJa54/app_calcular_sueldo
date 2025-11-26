import 'package:flutter/material.dart';
import '../themes/color_schema.dart';

class ProgressRing extends StatelessWidget {
  final double percent;
  final String label;

  const ProgressRing({super.key, required this.percent, this.label = 'Bono'});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      width: 150,
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: percent / 100,
            strokeWidth: 10,
            backgroundColor: ColorSchema.primaryColor.withOpacity(0.2),
            valueColor: const AlwaysStoppedAnimation(ColorSchema.primaryColor),
          ),
          Column(
            children: [
              Text(
                '${percent.toStringAsFixed(1)}%',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: ColorSchema.primaryColor,
                ),
              ),
              Text(label,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ))
            ],
          )
        ],
      ),
    );
  }
}
