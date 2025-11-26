import 'package:flutter/material.dart';
import '../themes/card_theme.dart';
import '../themes/chip_theme.dart';
import '../themes/color_schema.dart';

class FormCard extends StatelessWidget {
  final TextEditingController controller;
  final int selectedYears;
  final ValueChanged<int> onYearsChanged;
  final VoidCallback onCalculate;

  const FormCard({
    super.key,
    required this.controller,
    required this.selectedYears,
    required this.onYearsChanged,
    required this.onCalculate,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      decoration: CardThemeOwn.mainCard,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              labelText: 'Salario actual',
              prefixIcon: Icon(Icons.attach_money),
            ),
          ),
          const SizedBox(height: 20),

          Text('Años de servicio', style: theme.textTheme.titleMedium),
          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [1,2,3,4,5].map((y) {
              final selected = selectedYears == y;
              return GestureDetector(
                onTap: () => onYearsChanged(y),
                child: Container(
                  width: 45,
                  height: 45,
                  decoration: ChipThemeOwn.chip(selected),
                  alignment: Alignment.center,
                  child: Text(
                    y == 5 ? '5+' : '$y',
                    style: theme.textTheme.bodyMedium!.copyWith(
                      color: selected
                          ? ColorSchema.onPrimaryColor
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: onCalculate,
              child: const Text('Calcular aumento'),
            ),
          ),
        ],
      ),
    );
  }
}
