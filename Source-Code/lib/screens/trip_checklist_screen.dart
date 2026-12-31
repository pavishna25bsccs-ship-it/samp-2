import 'package:material_ui/material_ui.dart';

import '../core/constants.dart';
import '../models/packing_item.dart';
import '../models/trip.dart';
import '../widgets/empty_state.dart';

class TripChecklistScreen extends StatefulWidget {
  const TripChecklistScreen({
    super.key,
    required this.trip,
    this.onTripChanged,
  });

  final Trip trip;
  final ValueChanged<Trip>? onTripChanged;

  @override
  State<TripChecklistScreen> createState() => _TripChecklistScreenState();
}

class _TripChecklistScreenState extends State<TripChecklistScreen> {
  late Trip _trip = widget.trip;

  void _toggleItem(PackingItem item) {
    final updated = _trip.items
        .map(
          (i) => i.id == item.id ? i.copyWith(isPacked: !i.isPacked) : i,
        )
        .toList();
    setState(() => _trip = _trip.copyWith(items: updated));
    widget.onTripChanged?.call(_trip);
  }

  void _updateQuantity(PackingItem item, int delta) {
    final nextQty = item.quantity + delta;
    if (nextQty < 1) return;
    final updated = _trip.items
        .map(
          (i) => i.id == item.id ? i.copyWith(quantity: nextQty) : i,
        )
        .toList();
    setState(() => _trip = _trip.copyWith(items: updated));
    widget.onTripChanged?.call(_trip);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final percent = (_trip.progress * 100).round();

    return Scaffold(
      appBar: AppBar(title: Text(_trip.name)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Packing progress', style: textTheme.titleMedium),
                        Text(
                          '$percent%',
                          style: textTheme.titleMedium?.copyWith(
                            color: colors.primary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _trip.progress,
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_trip.packedCount} of ${_trip.totalCount} items packed',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (_trip.items.isEmpty)
              const EmptyState(
                icon: Icons.checklist_outlined,
                title: 'Checklist is empty',
                subtitle: 'Add packing items to organize them by category.',
              )
            else
              ...AppConstants.categories.map((category) {
                final items = _trip.items
                    .where((item) => item.category == category)
                    .toList();
                if (items.isEmpty) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(category, style: textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Card(
                        child: Column(
                          children: items
                              .map(
                                (item) => CheckboxListTile(
                                  value: item.isPacked,
                                  onChanged: (_) => _toggleItem(item),
                                  title: Text(
                                    item.name,
                                    style: TextStyle(
                                      decoration: item.isPacked
                                          ? TextDecoration.lineThrough
                                          : null,
                                    ),
                                  ),
                                  subtitle: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text('Qty: ${item.quantity}'),
                                      if (item.isEssential) ...[
                                        const SizedBox(width: 6),
                                        Icon(
                                          Icons.star,
                                          size: 16,
                                          color: colors.secondary,
                                        ),
                                      ],
                                    ],
                                  ),
                                  secondary: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        tooltip: 'Decrease quantity',
                                        onPressed: item.quantity > 1
                                            ? () => _updateQuantity(item, -1)
                                            : null,
                                        icon: const Icon(
                                          Icons.remove_circle_outline,
                                          size: 20,
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: 'Increase quantity',
                                        onPressed: () =>
                                            _updateQuantity(item, 1),
                                        icon: const Icon(
                                          Icons.add_circle_outline,
                                          size: 20,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    ],
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}
