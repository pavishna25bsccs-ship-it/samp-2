import 'package:flutter_test/flutter_test.dart';

import 'package:packsmart/models/packing_item.dart';
import 'package:packsmart/services/packing_generator.dart';

void main() {
  test('generates trekking items for cold weather and scales by duration', () {
    final items = PackingGenerator.generate(
      tripType: 'Trekking',
      durationDays: 4,
      weather: 'Cold',
      travelers: 1,
    );
    final names = items.map((e) => e.name).toSet();

    expect(names, contains('ID / Passport'));
    expect(names, contains('Trekking boots'));
    expect(names, contains('Warm jacket'));
    expect(names, contains('First aid kit'));

    final shirts = items.firstWhere((e) => e.name == 'Casual shirts');
    expect(shirts.quantity, 4);
  });

  test('merges duplicate items case-insensitively keeping higher quantity', () {
    final items = PackingGenerator.generate(
      tripType: 'Weekend',
      durationDays: 2,
      weather: 'Hot',
      existingItems: [
        PackingItem(
          id: 'custom_1',
          name: 'water bottle',
          category: 'Travel Essentials',
          quantity: 3,
        ),
      ],
    );

    final bottles =
        items.where((e) => e.name.toLowerCase() == 'water bottle').toList();
    expect(bottles.length, 1);
    expect(bottles.first.quantity, 3);
    expect(bottles.first.isEssential, isTrue);
  });
}
