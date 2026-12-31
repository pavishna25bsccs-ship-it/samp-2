import 'package:material_ui/material_ui.dart';

import '../models/trip.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onOpenTrips,
    required this.onOpenTemplates,
    required this.onCreateTrip,
    required this.onOpenForgotten,
    this.trips = const [],
  });

  final VoidCallback onOpenTrips;
  final VoidCallback onOpenTemplates;
  final VoidCallback onCreateTrip;
  final VoidCallback onOpenForgotten;
  final List<Trip> trips;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final totalItems = trips.fold<int>(0, (sum, t) => sum + t.totalCount);
    final packedItems = trips.fold<int>(0, (sum, t) => sum + t.packedCount);
    final pendingItems = totalItems - packedItems;
    final overallProgress = totalItems == 0 ? 0.0 : packedItems / totalItems;
    final percent = (overallProgress * 100).round();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('PackSmart', style: textTheme.headlineMedium),
                    const SizedBox(height: 2),
                    Text(
                      'Offline travel packing planner',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              CircleAvatar(
                radius: 22,
                backgroundColor: colors.primaryContainer,
                child: Icon(Icons.flight_takeoff, color: colors.primary),
              ),
            ],
          ),
          const SizedBox(height: 20),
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
                  'OVERALL PROGRESS',
                  style: textTheme.labelMedium?.copyWith(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$percent%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Text(
                        '$packedItems packed · $pendingItems pending',
                        style: const TextStyle(color: Colors.white70),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: overallProgress,
                    minHeight: 8,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: onCreateTrip,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: colors.primary,
                  ),
                  icon: const Icon(Icons.add),
                  label: const Text('Create trip'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _StatCard(
                  icon: Icons.luggage_outlined,
                  label: 'Saved trips',
                  value: '${trips.length}',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatCard(
                  icon: Icons.check_circle_outline,
                  label: 'Packed',
                  value: '$packedItems',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _StatCard(
                  icon: Icons.pending_actions_outlined,
                  label: 'Pending',
                  value: '$pendingItems',
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text('Quick shortcuts', style: textTheme.titleLarge),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _ShortcutCard(
                  icon: Icons.add_location_alt_outlined,
                  label: 'Create trip',
                  onTap: onCreateTrip,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ShortcutCard(
                  icon: Icons.checklist_outlined,
                  label: 'Saved lists',
                  onTap: onOpenTemplates,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ShortcutCard(
                  icon: Icons.warning_amber_rounded,
                  label: 'Forgotten',
                  onTap: onOpenForgotten,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Saved trips', style: textTheme.titleLarge),
              TextButton(
                onPressed: onOpenTrips,
                child: const Text('View all'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (trips.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Icon(Icons.explore_outlined, size: 32, color: colors.primary),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('No trips yet', style: textTheme.titleMedium),
                          const SizedBox(height: 2),
                          Text(
                            'Create your first trip to start tracking packing progress offline.',
                            style: textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...trips.take(3).map(
                  (trip) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: colors.primaryContainer,
                          child: Icon(Icons.place_outlined, color: colors.primary),
                        ),
                        title: Text(trip.name),
                        subtitle: Text(
                          '${trip.destination} · ${trip.packedCount}/${trip.totalCount} packed',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: onOpenTrips,
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        child: Column(
          children: [
            Icon(icon, color: colors.primary, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: textTheme.labelSmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _ShortcutCard extends StatelessWidget {
  const _ShortcutCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          child: Column(
            children: [
              Icon(icon, color: colors.secondary, size: 24),
              const SizedBox(height: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
