import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../themes/app_gradients.dart';
import '../themes/card_theme.dart';
import '../themes/color_schema.dart';
import '../viewmodels/employee_history_viewmodel.dart';
import '../routes/app_routes.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  String _formatDateTime(DateTime dt) {
    // dd/MM/yyyy HH:mm
    return '${dt.day.toString().padLeft(2, '0')}/'
        '${dt.month.toString().padLeft(2, '0')}/'
        '${dt.year} '
        '${dt.hour.toString().padLeft(2, '0')}:'
        '${dt.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'Historial de operarios',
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
            icon: const Icon(Icons.picture_as_pdf),
            color: colors.onPrimary,
            tooltip: 'Reporte PDF',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.report),
          ),
          Consumer<EmployeeHistoryViewmodel>(
            builder: (context, vm, _) {
              if (vm.history.isEmpty) return const SizedBox.shrink();
              return IconButton(
                icon: const Icon(Icons.delete_outline),
                color: colors.onPrimary,
                tooltip: 'Limpiar historial',
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Limpiar historial'),
                      content: const Text(
                          '¿Estás seguro de que deseas eliminar todos los registros?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cancelar'),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                            context
                                .read<EmployeeHistoryViewmodel>()
                                .clearHistory();
                          },
                          child: const Text('Aceptar'),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
      body: Container(
        decoration: AppGradients.mainBackground,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Consumer<EmployeeHistoryViewmodel>(
              builder: (context, vm, _) {
                final history = vm.history;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Historial de cálculos realizados',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: colors.onPrimary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      history.isEmpty
                          ? 'Aún no se han registrado operarios.'
                          : 'Total de registros: ${history.length}',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onPrimary.withOpacity(0.85),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Contenedor principal (card) con la lista
                    Expanded(
                      child: Container(
                        decoration: CardThemeOwn.mainCard,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        child: history.isEmpty
                            ? Center(
                                child: Text(
                                  'No hay registros en el historial.\nRealiza un cálculo en la pantalla principal.',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: colors.onSurface.withOpacity(0.7),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              )
                            : ListView.separated(
                                itemCount: history.length,
                                separatorBuilder: (_, __) =>
                                    const SizedBox(height: 8),
                                itemBuilder: (context, index) {
                                  final entry = history[index];
                                  final employee = entry.employee;
                                  final result = entry.result;

                                  return Container(
                                    decoration: CardThemeOwn.miniCard,
                                    padding: const EdgeInsets.all(12),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        // “Avatar” con el índice
                                        Container(
                                          width: 38,
                                          height: 38,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: ColorSchema.primaryColor
                                                .withOpacity(0.15),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            '${index + 1}',
                                            style: theme
                                                .textTheme.bodyMedium
                                                ?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color:
                                                  ColorSchema.primaryColor,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 12),

                                        // Información principal
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                children: [
                                                  Text(
                                                    'Salario: \$${employee.salary.toStringAsFixed(2)}',
                                                    style: theme.textTheme
                                                        .bodyMedium
                                                        ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  Text(
                                                    _formatDateTime(
                                                        entry.timestamp),
                                                    style: theme.textTheme
                                                        .bodySmall
                                                        ?.copyWith(
                                                      color: colors.onSurface
                                                          .withOpacity(0.6),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                'Años de servicio: ${employee.yearsOfExperience.toStringAsFixed(0)}',
                                                style: theme
                                                    .textTheme.bodySmall
                                                    ?.copyWith(
                                                  color: colors.onSurface
                                                      .withOpacity(0.8),
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Row(
                                                children: [
                                                  Icon(Icons.savings_outlined,
                                                      size: 16,
                                                      color: ColorSchema
                                                          .primaryColor),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    'Bono: \$${result.bonus.toStringAsFixed(2)}',
                                                    style: theme
                                                        .textTheme.bodySmall,
                                                  ),
                                                  const SizedBox(width: 12),
                                                  Icon(
                                                      Icons
                                                          .monetization_on_outlined,
                                                      size: 16,
                                                      color: ColorSchema
                                                          .secondaryColor),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    'Final: \$${result.finalSalary.toStringAsFixed(2)}',
                                                    style: theme
                                                        .textTheme.bodySmall,
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
