import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:packsmart/models/packing_item.dart';
import 'package:packsmart/models/packing_template.dart';
import 'package:packsmart/models/trip.dart';
import 'package:packsmart/providers/packsmart_controller.dart';

void main() {
  test('persists and restores trips, checklist progress, and templates', () async {
    SharedPreferences.setMockInitialValues({});

    final controller = PackSmartController();
    await controller.load();
    expect(controller.isLoaded, isTrue);
    expect(controller.templates.length, 3); // Default Weekend, Trekking, Business

    final trip = Trip(
      id: 'trip_1',
      name: 'Ooty Hills',
      destination: 'Ooty',
      startDate: DateTime.utc(2026, 12, 20),
      endDate: DateTime.utc(2026, 12, 22),
      tripType: 'Trekking',
      weather: 'Cold',
      items: [
        PackingItem(id: 'i1', name: 'Jacket', category: 'Clothing', isPacked: true),
        PackingItem(id: 'i2', name: 'Boots', category: 'Clothing', isPacked: false),
      ],
    );
    await controller.addTrip(trip);

    final customTemplate = PackingTemplate(
      id: 'tpl_custom',
      name: 'Photography Trip',
      tripType: 'Custom',
      items: [
        PackingItem(id: 'c1', name: 'Camera', category: 'Electronics', isEssential: true),
      ],
    );
    await controller.saveTemplate(customTemplate);

    // Simulate app restart with a fresh controller instance.
    final restarted = PackSmartController();
    await restarted.load();

    expect(restarted.trips.length, 1);
    expect(restarted.trips.first.name, 'Ooty Hills');
    expect(restarted.trips.first.packedCount, 1);
    expect(restarted.trips.first.totalCount, 2);
    expect(restarted.templates.any((t) => t.id == 'tpl_custom'), isTrue);
  });
}
