import 'package:flutter_test/flutter_test.dart';

import 'package:packsmart/models/packing_item.dart';
import 'package:packsmart/models/trip.dart';
import 'package:packsmart/services/packing_share_service.dart';

void main() {
  test('excludes private notes by default when formatting share text', () {
    final trip = Trip(
      id: 't1',
      name: 'Goa Trip',
      destination: 'Goa',
      startDate: DateTime.utc(2026, 12, 10),
      endDate: DateTime.utc(2026, 12, 12),
      tripType: 'Weekend',
      weather: 'Hot',
      notes: 'Secret hotel PIN 1234',
      items: [
        PackingItem(
          id: 'i1',
          name: 'Passport',
          category: 'Documents',
          isPacked: true,
          notes: 'Locker code 9999',
        ),
      ],
    );

    final defaultText = PackingShareService.formatPackingList(trip);
    expect(defaultText, contains('Goa Trip — Goa'));
    expect(defaultText, contains('Passport'));
    expect(defaultText, isNot(contains('Secret hotel PIN 1234')));
    expect(defaultText, isNot(contains('Locker code 9999')));

    final withNotes =
        PackingShareService.formatPackingList(trip, includeNotes: true);
    expect(withNotes, contains('Secret hotel PIN 1234'));
    expect(withNotes, contains('Locker code 9999'));
  });
}
