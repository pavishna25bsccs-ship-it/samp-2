import '../models/packing_item.dart';
import '../models/packing_template.dart';

abstract final class DefaultTemplates {
  static List<PackingTemplate> all() {
    final seedTime = DateTime.utc(2026, 1, 1);

    PackingItem item(
      String id,
      String name,
      String category, {
      int quantity = 1,
      bool essential = false,
    }) {
      return PackingItem(
        id: id,
        name: name,
        category: category,
        quantity: quantity,
        isEssential: essential,
        createdAt: seedTime,
        updatedAt: seedTime,
      );
    }

    return [
      PackingTemplate(
        id: 'tpl_weekend',
        name: 'Weekend Getaway',
        tripType: 'Weekend',
        description: 'Light essentials for a 2–3 day short trip.',
        isBuiltIn: true,
        createdAt: seedTime,
        updatedAt: seedTime,
        items: [
          item('w1', 'Casual T-shirts', 'Clothing', quantity: 3),
          item('w2', 'Jeans / shorts', 'Clothing', quantity: 2),
          item('w3', 'Toothbrush & toothpaste', 'Toiletries', essential: true),
          item('w4', 'ID / Driver license', 'Documents', essential: true),
          item('w5', 'Phone charger', 'Electronics', essential: true),
          item('w6', 'Personal medicines', 'Medicines', essential: true),
          item('w7', 'Band-aids', 'First Aid'),
          item('w8', 'Water bottle', 'Travel Essentials', essential: true),
        ],
      ),
      PackingTemplate(
        id: 'tpl_trekking',
        name: 'Trekking Adventure',
        tripType: 'Trekking',
        description: 'Trail-ready gear, layers, and safety essentials.',
        isBuiltIn: true,
        createdAt: seedTime,
        updatedAt: seedTime,
        items: [
          item('t1', 'Moisture-wicking shirts', 'Clothing', quantity: 3),
          item('t2', 'Trekking boots & socks', 'Clothing', quantity: 2, essential: true),
          item('t3', 'Rain jacket', 'Clothing', essential: true),
          item('t4', 'Sunscreen & lip balm', 'Toiletries'),
          item('t5', 'Trail permits & ID', 'Documents', essential: true),
          item('t6', 'Power bank', 'Electronics', essential: true),
          item('t7', 'Headlamp', 'Electronics', essential: true),
          item('t8', 'Pain reliever & ORS', 'Medicines', essential: true),
          item('t9', 'First aid kit', 'First Aid', essential: true),
          item('t10', 'Hydration bottle', 'Travel Essentials', essential: true),
        ],
      ),
      PackingTemplate(
        id: 'tpl_business',
        name: 'Business Trip',
        tripType: 'Business',
        description: 'Work-ready attire, tech, and travel documents.',
        isBuiltIn: true,
        createdAt: seedTime,
        updatedAt: seedTime,
        items: [
          item('b1', 'Formal shirts', 'Clothing', quantity: 3, essential: true),
          item('b2', 'Blazer / trousers', 'Clothing', quantity: 2),
          item('b3', 'Grooming kit', 'Toiletries'),
          item('b4', 'ID / Passport & tickets', 'Documents', essential: true),
          item('b5', 'Laptop & charger', 'Electronics', essential: true),
          item('b6', 'Phone charger & earbuds', 'Electronics', essential: true),
          item('b7', 'Personal medicines', 'Medicines'),
          item('b8', 'Hand sanitizer', 'First Aid'),
          item('b9', 'Notebook & pen', 'Travel Essentials'),
        ],
      ),
    ];
  }
}
