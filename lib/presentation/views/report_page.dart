import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';

import '../themes/app_gradients.dart';
import '../themes/card_theme.dart';
import '../viewmodels/employee_history_viewmodel.dart';
import '../widgets/report_actions_card.dart';

class ReportPage extends StatelessWidget {
  const ReportPage({super.key});

  String _formatDateTime(DateTime dt) {
    return '${dt.day.toString().padLeft(2, '0')}/'
        '${dt.month.toString().padLeft(2, '0')}/'
        '${dt.year} '
        '${dt.hour.toString().padLeft(2, '0')}:'
        '${dt.minute.toString().padLeft(2, '0')}';
  }

  Future<Uint8List> _buildPdf(
    PdfPageFormat format,
    EmployeeHistoryViewmodel historyVm,
  ) async {
    final pdf = pw.Document();
    final history = historyVm.history;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: format,
        margin: const pw.EdgeInsets.all(24),
        build: (context) {
          return [
            pw.Header(
              level: 0,
              child: pw.Text(
                'Reporte de Operarios - Aumentos calculados',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
            ),
            pw.Text(
              'Generado: ${_formatDateTime(DateTime.now())}',
              style: const pw.TextStyle(fontSize: 10),
            ),
            pw.SizedBox(height: 16),
            if (history.isEmpty)
              pw.Text(
                'No existen registros en el historial.',
                style: pw.TextStyle(
                  fontSize: 12,
                  fontStyle: pw.FontStyle.italic,
                ),
              )
            else ...[
              pw.Text(
                'Total de registros: ${history.length}',
                style: const pw.TextStyle(fontSize: 12),
              ),
              pw.SizedBox(height: 12),
              pw.Table.fromTextArray(
                headers: const [
                  'N°',
                  'Salario',
                  'Años',
                  'Bono',
                  'Salario final',
                  'Fecha cálculo',
                ],
                data: [
                  for (int i = 0; i < history.length; i++)
                    [
                      (i + 1).toString(),
                      '\$${history[i].employee.salary.toStringAsFixed(2)}',
                      history[i]
                          .employee
                          .yearsOfExperience
                          .toStringAsFixed(0),
                      '\$${history[i].result.bonus.toStringAsFixed(2)}',
                      '\$${history[i].result.finalSalary.toStringAsFixed(2)}',
                      _formatDateTime(history[i].timestamp),
                    ],
                ],
                headerStyle: pw.TextStyle(
                  fontWeight: pw.FontWeight.bold,
                  fontSize: 10,
                ),
                cellStyle: const pw.TextStyle(fontSize: 9),
                headerDecoration: const pw.BoxDecoration(
                  color: PdfColors.grey300,
                ),
                cellAlignment: pw.Alignment.centerLeft,
                columnWidths: {
                  0: const pw.FlexColumnWidth(0.5),
                  1: const pw.FlexColumnWidth(1.2),
                  2: const pw.FlexColumnWidth(0.7),
                  3: const pw.FlexColumnWidth(1.2),
                  4: const pw.FlexColumnWidth(1.3),
                  5: const pw.FlexColumnWidth(2.0),
                },
              ),
            ],
          ];
        },
      ),
    );

    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final historyVm = context.watch<EmployeeHistoryViewmodel>();
    final hasData = historyVm.history.isNotEmpty;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          'Reporte PDF',
          style: theme.textTheme.titleMedium?.copyWith(
            color: colors.onPrimary,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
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
                  'Reporte de aumentos de operarios',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  hasData
                      ? 'Se incluirán ${historyVm.history.length} registros en el PDF.'
                      : 'No hay registros en el historial. El PDF saldrá vacío.',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onPrimary.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 20),

                // Card principal con acciones de reporte
                Expanded(
                  child: Container(
                    decoration: CardThemeOwn.mainCard,
                    padding: const EdgeInsets.all(20),
                    child: ReportActionsCard(
                      hasData: hasData,
                      onPreview: () async {
                        await Printing.layoutPdf(
                          onLayout: (format) => _buildPdf(format, historyVm),
                        );
                      },
                      onShare: () async {
                        final bytes = await _buildPdf(
                          PdfPageFormat.a4,
                          historyVm,
                        );
                        await Printing.sharePdf(
                          bytes: bytes,
                          filename: 'reporte_operarios.pdf',
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
