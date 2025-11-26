import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/employee_viewmodel.dart';
import '../themes/card_theme.dart';
import 'progress_ring.dart';
import 'mini_info_card.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<EmployeeViewmodel>();

    if (!vm.hasResult || vm.resultEmployee == null) {
      return Center(
        child: Text(
          'Aún no se ha realizado ningún cálculo.',
          textAlign: TextAlign.center,
        ),
      );
    }

    final result = vm.resultEmployee!;
    // Aseguramos que el tipo sea double
    final double percent = result.bonus == 0
        ? 0.0
        : (result.bonus / (result.finalSalary - result.bonus)) * 100.0;

    return Container(
      decoration: CardThemeOwn.mainCard,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const SizedBox(height: 10),
          ProgressRing(percent: percent),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: MiniInfoCard(
                  label: 'Bono',
                  value: '\$${result.bonus.toStringAsFixed(2)}',
                  icon: Icons.savings_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: MiniInfoCard(
                  label: 'Salario final',
                  value: '\$${result.finalSalary.toStringAsFixed(2)}',
                  icon: Icons.monetization_on,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
