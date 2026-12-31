import 'package:flutter_test/flutter_test.dart';

import 'package:packsmart/models/forgotten_item.dart';
import 'package:packsmart/models/packing_item.dart';
import 'package:packsmart/services/forgotten_recommender.dart';

void main() {
  test('recommends matching forgotten items and prevents duplicates', () {
    final history = [
      ForgottenItem(
        id: 'f1',
        tripId: 't1',
        name: 'Power bank',
        category: 'Electronics',
        tripType: 'Trekking',
        destination: 'Manali',
      ),
      ForgottenItem(
        id: 'f2',
        tripId: 't2',
        name: 'power bank',
        category: 'Electronics',
        tripType: 'Trekking',
        destination: 'Ooty',
      ),
      ForgottenItem(
        id: 'f3',
        tripId: 't3',
        name: 'Umbrella',
        category: 'Travel Essentials',
        tripType: 'Business',
        destination: 'Mumbai',
      ),
      ForgottenItem(
        id: 'f4',
        tripId: 't4',
        name: 'Headlamp',
        category: 'Electronics',
        tripType: 'Trekking',
        destination: 'Manali',
      ),
    ];

    final recs = ForgottenRecommender.recommend(
      history: history,
      tripType: 'Trekking',
      destination: 'Coorg',
      existingItems: [
        PackingItem(id: 'e1', name: 'Headlamp', category: 'Electronics'),
      ],
    );

    expect(recs.length, 1);
    expect(recs.first.name, 'Power bank');
  });
}
