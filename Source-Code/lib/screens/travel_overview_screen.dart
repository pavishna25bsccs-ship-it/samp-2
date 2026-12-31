import 'package:material_ui/material_ui.dart';

import '../models/trip.dart';
import '../services/packing_share_service.dart';

class TravelOverviewScreen extends StatefulWidget {
  const TravelOverviewScreen({super.key, required this.trip});

  final Trip trip;

  @override
  State<TravelOverviewScreen> createState() => _TravelOverviewScreenState();
}

class _TravelOverviewScreenState extends State<TravelOverviewScreen> {
  bool _includeNotes = false;

  Future<void> _sharePackingList() async {
    await PackingShareService.copyToClipboard(
      widget.trip,
      includeNotes: _includeNotes,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _includeNotes
              ? 'Packing list copied (including notes).'
              : 'Packing list copied (private notes excluded).',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final percent = (trip.progress * 100).round();
    final remaining = trip.totalCount - trip.packedCount;

    return Scaffold(
      appBar: AppBar(title: const Text('Travel overview')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [colors.primary, colors.tertiary],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    trip.name,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.place_outlined,
                          color: Colors.white70, size: 18),
                      const SizedBox(width: 6),
                      Text(
                        trip.destination,
                        style: const TextStyle(color: Colors.white, fontSize: 15),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _InfoPill(
                        label:
                            '${trip.durationDays} ${trip.durationDays == 1 ? 'day' : 'days'}',
                      ),
                      _InfoPill(label: trip.tripType),
                      _InfoPill(label: trip.weather),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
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
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: trip.progress,
                        minHeight: 10,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${trip.packedCount} packed · $remaining remaining (${trip.totalCount} total)',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Include private notes when sharing'),
                    subtitle: const Text('Off by default to keep notes private.'),
                    value: _includeNotes,
                    onChanged: (value) =>
                        setState(() => _includeNotes = value),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: _sharePackingList,
                        icon: const Icon(Icons.share_outlined),
                        label: const Text('Share packing list'),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
