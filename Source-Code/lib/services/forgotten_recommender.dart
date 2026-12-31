import '../models/forgotten_item.dart';
import '../models/packing_item.dart';

abstract final class ForgottenRecommender {
  /// Returns deduplicated forgotten items that match a similar trip
  /// (same [tripType] or overlapping [destination]) and are not already in
  /// [existingItems].
  static List<ForgottenItem> recommend({
    required List<ForgottenItem> history,
    required String tripType,
    required String destination,
    List<PackingItem> existingItems = const [],
    Set<String> dismissedIds = const {},
  }) {
    final normalizedType = tripType.trim().toLowerCase();
    final normalizedDest = destination.trim().toLowerCase();
    final existingNames =
        existingItems.map((e) => e.name.trim().toLowerCase()).toSet();
    final seenNames = <String>{};
    final matches = <ForgottenItem>[];

    for (final item in history) {
      if (dismissedIds.contains(item.id)) continue;

      final itemName = item.name.trim().toLowerCase();
      if (existingNames.contains(itemName) || seenNames.contains(itemName)) {
        continue;
      }

      final sameType = item.tripType.trim().toLowerCase() == normalizedType;
      final itemDest = item.destination.trim().toLowerCase();
      final similarDest = normalizedDest.isNotEmpty &&
          itemDest.isNotEmpty &&
          (itemDest.contains(normalizedDest) ||
              normalizedDest.contains(itemDest));

      if (sameType || similarDest) {
        seenNames.add(itemName);
        matches.add(item);
      }
    }

    return matches;
  }
}
