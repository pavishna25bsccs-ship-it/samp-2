import 'package:flutter_test/flutter_test.dart';

import 'package:packsmart/models/forgotten_item.dart';
import 'package:packsmart/models/packing_item.dart';
import 'package:packsmart/models/trip.dart';

void main() {
  group('PackingItem', () {
    test('serializes and deserializes JSON', () {
      final now = DateTime.utc(2026, 12, 31, 10, 0);
      final item = PackingItem(
        id: 'item-1',
        name: 'Passport',
        category: 'Documents',
        quantity: 1,
        isPacked: true,
        isEssential: true,
        notes: 'Check expiry',
        createdAt: now,
        updatedAt: now,
      );
      final restored = PackingItem.fromJson(item.toJson());
      expect(restored.id, 'item-1');
      expect(restored.name, 'Passport');
      expect(restored.category, 'Documents');
      expect(restored.isPacked, isTrue);
      expect(restored.createdAt, now);
    });

    test('validates quantity and required fields', () {
      expect(
        () => PackingItem(id: 'i1', name: 'Shirt', category: 'Clothing', quantity: 0),
        throwsArgumentError,
      );
      expect(
        () => PackingItem(id: '', name: 'Shirt', category: 'Clothing'),
        throwsArgumentError,
      );
    });
  });

  group('Trip', () {
    test('computes durationDays and round-trips JSON', () {
      final start = DateTime.utc(2026, 12, 10);
      final end = DateTime.utc(2026, 12, 12);
      final trip = Trip(
        id: 'trip-1',
        name: 'Beach Escape',
        destination: 'Goa',
        startDate: start,
        endDate: end,
        weather: 'Sunny',
        items: [
          PackingItem(id: 'i1', name: 'Sunscreen', category: 'Toiletries', isPacked: true),
          PackingItem(id: 'i2', name: 'Hat', category: 'Clothing'),
        ],
        createdAt: start,
        updatedAt: start,
      );
      expect(trip.durationDays, 3);
      expect(trip.progress, 0.5);

      final restored = Trip.fromJson(trip.toJson());
      expect(restored.destination, 'Goa');
      expect(restored.weather, 'Sunny');
      expect(restored.items.length, 2);
    });

    test('rejects endDate before startDate', () {
      expect(
        () => Trip(
          id: 't1',
          name: 'Bad Dates',
          destination: 'Nowhere',
          startDate: DateTime.utc(2026, 12, 12),
          endDate: DateTime.utc(2026, 12, 10),
        ),
        throwsArgumentError,
      );
    });
  });

  group('ForgottenItem', () {
    test('round-trips JSON and validates tripId', () {
      final now = DateTime.utc(2026, 12, 31);
      final item = ForgottenItem(
        id: 'f1',
        tripId: 'trip-1',
        name: 'Charger',
        category: 'Electronics',
        quantity: 2,
        isResolved: false,
        notes: 'Buy at airport',
        createdAt: now,
        updatedAt: now,
      );
      final restored = ForgottenItem.fromJson(item.toJson());
      expect(restored.tripId, 'trip-1');
      expect(restored.quantity, 2);
      expect(restored.isResolved, isFalse);

      expect(
        () => ForgottenItem(id: 'f2', tripId: '', name: 'Socks', category: 'Clothing'),
        throwsArgumentError,
      );
    });
  });
}
