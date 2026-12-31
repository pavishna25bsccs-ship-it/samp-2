import 'package:material_ui/material_ui.dart';

import '../models/forgotten_item.dart';

class ForgottenRecommendationsCard extends StatelessWidget {
  const ForgottenRecommendationsCard({
    super.key,
    required this.recommendations,
    required this.onInclude,
    required this.onDismiss,
  });

  final List<ForgottenItem> recommendations;
  final ValueChanged<ForgottenItem> onInclude;
  final ValueChanged<ForgottenItem> onDismiss;

  @override
  Widget build(BuildContext context) {
    if (recommendations.isEmpty) return const SizedBox.shrink();
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      color: colors.secondaryContainer.withValues(alpha: 0.45),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.history_edu_outlined, color: colors.secondary),
                const SizedBox(width: 8),
                Text(
                  'Recommended from past trips',
                  style: textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...recommendations.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.name, style: textTheme.bodyLarge),
                          const SizedBox(height: 2),
                          Text(
                            'Forgot last time · ${item.category}',
                            style: textTheme.labelSmall?.copyWith(
                              color: colors.secondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () => onDismiss(item),
                      child: const Text('Dismiss'),
                    ),
                    FilledButton.tonal(
                      onPressed: () => onInclude(item),
                      child: const Text('Include'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
