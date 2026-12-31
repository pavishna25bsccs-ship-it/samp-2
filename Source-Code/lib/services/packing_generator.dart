import 'dart:math';

import '../models/packing_item.dart';

abstract final class PackingGenerator {
  /// Generates a personalized, deduplicated offline packing list based on
  /// [tripType], [durationDays], [weather], and [travelers].
  static List<PackingItem> generate({
    required String tripType,
    required int durationDays,
    required String weather,
    int travelers = 1,
    List<PackingItem> existingItems = const [],
  }) {
    final days = max(1, durationDays);
    final people = max(1, travelers);
    final now = DateTime.now();
    final merged = <String, PackingItem>{};

    void addItem(
      String name,
      String category, {
      int quantity = 1,
      bool isEssential = false,
      String notes = '',
    }) {
      final key = name.trim().toLowerCase();
      final qty = max(1, quantity);
      final existing = merged[key];
      if (existing != null) {
        merged[key] = existing.copyWith(
          quantity: max(existing.quantity, qty),
          isEssential: existing.isEssential || isEssential,
          notes: existing.notes.isNotEmpty ? existing.notes : notes,
          updatedAt: now,
        );
        return;
      }
      merged[key] = PackingItem(
        id: 'gen_${key.replaceAll(RegExp(r'[^a-z0-9]+'), '_')}_${merged.length}',
        name: name.trim(),
        category: category,
        quantity: qty,
        isEssential: isEssential,
        notes: notes,
        createdAt: now,
        updatedAt: now,
      );
    }

    // Preserve any existing items first so generator merges cleanly with them.
    for (final item in existingItems) {
      merged[item.name.trim().toLowerCase()] = item;
    }

    // Common essentials for every trip.
    addItem('Casual shirts', 'Clothing', quantity: min(days, 7) * people);
    addItem('Underwear', 'Clothing', quantity: min(days + 1, 10) * people, isEssential: true);
    addItem('Socks', 'Clothing', quantity: min(days + 1, 10) * people);
    addItem('Toothbrush & toothpaste', 'Toiletries', quantity: people, isEssential: true);
    addItem('ID / Passport', 'Documents', quantity: people, isEssential: true);
    addItem('Tickets & booking info', 'Documents', quantity: 1, isEssential: true);
    addItem('Phone charger', 'Electronics', quantity: 1, isEssential: true);
    addItem('Personal medicines', 'Medicines', quantity: 1, isEssential: true);
    addItem('First aid kit', 'First Aid', quantity: 1, isEssential: true);
    addItem('Water bottle', 'Travel Essentials', quantity: people, isEssential: true);

    // Trip-type specific rules.
    switch (tripType.trim().toLowerCase()) {
      case 'trekking':
        addItem('Trekking boots', 'Clothing', quantity: people, isEssential: true);
        addItem('Quick-dry trousers', 'Clothing', quantity: min(days, 4) * people);
        addItem('Power bank', 'Electronics', quantity: 1, isEssential: true);
        addItem('Headlamp', 'Electronics', quantity: people, isEssential: true);
        addItem('ORS & pain reliever', 'Medicines', quantity: 1, isEssential: true);
        addItem('Trail permits', 'Documents', quantity: 1, isEssential: true);
        addItem('Band-aids & blister tape', 'First Aid', quantity: 1, isEssential: true);
        addItem('Daypack', 'Travel Essentials', quantity: people, isEssential: true);
      case 'business':
        addItem('Formal shirts', 'Clothing', quantity: min(days, 5) * people, isEssential: true);
        addItem('Blazer / formal trousers', 'Clothing', quantity: min(days, 3) * people);
        addItem('Grooming kit', 'Toiletries', quantity: people);
        addItem('Laptop & charger', 'Electronics', quantity: 1, isEssential: true);
        addItem('Earbuds / headset', 'Electronics', quantity: 1);
        addItem('Business cards', 'Documents', quantity: 1);
        addItem('Notebook & pen', 'Travel Essentials', quantity: 1);
      case 'weekend':
        addItem('Jeans / shorts', 'Clothing', quantity: min(days, 3) * people);
        addItem('Light jacket', 'Clothing', quantity: people);
        addItem('Sunglasses', 'Travel Essentials', quantity: people);
      default:
        addItem('Comfortable trousers', 'Clothing', quantity: min(days, 4) * people);
        addItem('Travel pillow', 'Travel Essentials', quantity: people);
    }

    // Weather-specific rules.
    switch (weather.trim().toLowerCase()) {
      case 'hot':
        addItem('Sunscreen', 'Toiletries', quantity: 1, isEssential: true);
        addItem('Cap / sun hat', 'Clothing', quantity: people);
        addItem('Sunglasses', 'Travel Essentials', quantity: people);
        addItem('ORS & electrolytes', 'Medicines', quantity: 1);
      case 'cold':
        addItem('Warm jacket', 'Clothing', quantity: people, isEssential: true);
        addItem('Thermal innerwear', 'Clothing', quantity: min(days, 4) * people, isEssential: true);
        addItem('Gloves & beanie', 'Clothing', quantity: people);
        addItem('Lip balm & moisturizer', 'Toiletries', quantity: people);
      case 'rainy':
        addItem('Rain jacket / poncho', 'Clothing', quantity: people, isEssential: true);
        addItem('Umbrella', 'Travel Essentials', quantity: people, isEssential: true);
        addItem('Waterproof pouch', 'Travel Essentials', quantity: 1);
        addItem('Extra socks', 'Clothing', quantity: min(days, 4) * people);
      default:
        addItem('Light layer / cardigan', 'Clothing', quantity: people);
    }

    return merged.values.toList();
  }
}
