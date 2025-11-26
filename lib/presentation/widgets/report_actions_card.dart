import 'package:flutter/material.dart';
import '../themes/color_schema.dart';

class ReportActionsCard extends StatelessWidget {
  final bool hasData;
  final VoidCallback onPreview;
  final VoidCallback onShare;

  const ReportActionsCard({
    super.key,
    required this.hasData,
    required this.onPreview,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: ColorSchema.primaryColor.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.picture_as_pdf,
                color: ColorSchema.primaryColor,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Genera un reporte PDF con todos los operarios calculados, incluyendo salario, años de servicio, bono y salario final.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurface.withOpacity(0.8),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'Acciones disponibles',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        // Botón ver/ imprimir
        SizedBox(
          height: 48,
          child: ElevatedButton.icon(
            onPressed: onPreview,
            icon: const Icon(Icons.visibility_outlined),
            label: const Text('Ver / Imprimir PDF'),
          ),
        ),
        const SizedBox(height: 12),
        // Botón descargar / compartir
        SizedBox(
          height: 48,
          child: ElevatedButton.icon(
            onPressed: onShare,
            icon: const Icon(Icons.share_outlined),
            label: const Text('Descargar / Compartir PDF'),
          ),
        ),
        const SizedBox(height: 24),
        Divider(color: colors.onSurface.withOpacity(0.1)),
        const SizedBox(height: 12),
        Text(
          'Nota',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          hasData
              ? 'El reporte se generará con la información del historial actual.'
              : 'Actualmente no hay registros. Puedes generar el PDF, pero aparecerá sin datos.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: colors.onSurface.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}
