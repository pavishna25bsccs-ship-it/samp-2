import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:packsmart/core/constants.dart';
import 'package:packsmart/models/forgotten_item.dart';
import 'package:packsmart/models/packing_item.dart';
import 'package:packsmart/models/trip.dart';
import 'package:packsmart/providers/packsmart_controller.dart';
import 'package:packsmart/screens/trip_checklist_screen.dart';
import 'package:packsmart/services/forgotten_recommender.dart';
import 'package:packsmart/services/packing_generator.dart';

void main() {
  group('All trip types and weather conditions', () {
    for (final tripType in AppConstants.tripTypes) {
      for (final weather in AppConstants.weatherOptions) {
        test('generates valid checklist for $tripType + ${weather.label}', () {
          final items = PackingGenerator.generate(
            tripType: tripType,
            durationDays: 5,
            weather: weather.label,
          );
          expect(items, isNotEmpty);
          expect(items.every((i) => i.quantity >= 1), isTrue);

          final names = items.map((e) => e.name.toLowerCase()).toList();
          expect(names.toSet().length, names.length);

          // One-time essentials must stay at quantity 1 regardless of duration.
          final charger = items.firstWhere((i) => i.name == 'Phone charger');
          final firstAid = items.firstWhere((i) => i.name == 'First aid kit');
          expect(charger.quantity, 1);
          expect(firstAid.quantity, 1);
        });
      }
    }
  });

  group('Forgotten item recommender dismissal', () {
    test('skips dismissed items and matches overlapping destinations', () {
      final history = [
        ForgottenItem(
          id: 'd1',
          tripId: 't1',
          name: 'Umbrella',
          category: 'Travel Essentials',
          tripType: 'Business',
          destination: 'Goa Beach',
        ),
        ForgottenItem(
          id: 'd2',
          tripId: 't2',
          name: 'Sunglasses',
          category: 'Travel Essentials',
          tripType: 'Business',
          destination: 'Goa',
        ),
      ];

      final recs = ForgottenRecommender.recommend(
        history: history,
        tripType: 'Weekend',
        destination: 'Goa',
        dismissedIds: {'d1'},
      );
      expect(recs.map((r) => r.name), ['Sunglasses']);
    });
  });

  group('Offline controller CRUD persistence', () {
    test('updateTrip and deleteTrip persist across restart', () async {
      SharedPreferences.setMockInitialValues({});
      final controller = PackSmartController();
      await controller.load();

      final trip = Trip(
        id: 't_crud',
        name: 'Kodaikanal',
        destination: 'Kodaikanal',
        startDate: DateTime.utc(2026, 12, 1),
        endDate: DateTime.utc(2026, 12, 3),
        tripType: 'Weekend',
        weather: 'Mild',
      );
      await controller.addTrip(trip);
      await controller.updateTrip(trip.copyWith(name: 'Kodaikanal Updated'));

      final afterUpdate = PackSmartController();
      await afterUpdate.load();
      expect(afterUpdate.trips.single.name, 'Kodaikanal Updated');

      await afterUpdate.deleteTrip('t_crud');
      final afterDelete = PackSmartController();
      await afterDelete.load();
      expect(afterDelete.trips, isEmpty);
    });
  });

  group('TripChecklistScreen search, filter, and reset', () {
    testWidgets('filters by search and status, then resets with confirmation',
        (tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final trip = Trip(
        id: 't_ui',
        name: 'Test Trip',
        destination: 'Mysore',
        startDate: DateTime.utc(2026, 12, 10),
        endDate: DateTime.utc(2026, 12, 11),
        items: [
          PackingItem(
            id: 'i1',
            name: 'Sunscreen',
            category: 'Toiletries',
            isPacked: true,
          ),
          PackingItem(
            id: 'i2',
            name: 'Passport',
            category: 'Documents',
            isPacked: false,
          ),
        ],
      );

      await tester.pumpWidget(MaterialApp(home: TripChecklistScreen(trip: trip)));
      expect(find.textContaining('1 packed · 1 remaining (2 total)'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Pass');
      await tester.pumpAndSettle();
      expect(find.text('Passport'), findsOneWidget);
      expect(find.text('Sunscreen'), findsNothing);

      await tester.enterText(find.byType(TextField), '');
      await tester.tap(find.text('Packed').first);
      await tester.pumpAndSettle();
      expect(find.text('Sunscreen'), findsOneWidget);
      expect(find.text('Passport'), findsNothing);

      await tester.tap(find.byTooltip('Reset checklist'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Reset'));
      await tester.pumpAndSettle();
      expect(find.textContaining('0 packed · 2 remaining (2 total)'), findsOneWidget);
    });
  });
}
