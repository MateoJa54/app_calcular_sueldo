import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../themes/app_gradients.dart';
import '../widgets/form_card.dart';
import '../widgets/result_card.dart';
import '../routes/app_routes.dart';
import '../viewmodels/employee_viewmodel.dart';
import '../viewmodels/employee_history_viewmodel.dart';
import '../../domain/entities/employee.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _salaryCtrl = TextEditingController();
  int _selectedYears = 1;

  @override
  void dispose() {
    _salaryCtrl.dispose();
    super.dispose();
  }

  void _calculate() {
    final employeeVm = context.read<EmployeeViewmodel>();
    final historyVm = context.read<EmployeeHistoryViewmodel>();

    final text = _salaryCtrl.text.trim();
    final salary = double.tryParse(text);

    if (salary == null || salary <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Ingresa un salario válido (número mayor que 0).'),
        ),
      );
      return;
    }

    // 5 = "5 o más" -> lo interpretamos como 10 años de experiencia
    final double yearsForUseCase =
        _selectedYears == 5 ? 10.0 : _selectedYears.toDouble();

    final result = employeeVm.calculateBonus(salary, yearsForUseCase);

    final employee = Employee(
      salary: salary,
      yearsOfExperience: yearsForUseCase,
    );
    historyVm.addEntry(employee, result);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'Aumento de operario',
          style: theme.textTheme.titleMedium?.copyWith(
            color: colors.onPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            color: colors.onPrimary,
            tooltip: 'Ver historial',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.history),
          ),
        ],
      ),
      body: Container(
        decoration: AppGradients.mainBackground,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Calcula el aumento y salario final del operario',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Ingresa el salario actual y selecciona los años de servicio.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onPrimary.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 20),

                // Tarjeta de formulario
                FormCard(
                  controller: _salaryCtrl,
                  selectedYears: _selectedYears,
                  onYearsChanged: (value) {
                    setState(() => _selectedYears = value);
                  },
                  onCalculate: _calculate,
                ),
                const SizedBox(height: 16),

                // Tarjeta de resultado
                const Expanded(
                  child: ResultCard(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
