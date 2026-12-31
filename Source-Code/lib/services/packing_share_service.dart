import 'package:flutter/services.dart';

import '../core/constants.dart';
import '../models/trip.dart';

abstract final class PackingShareService {
  /// Formats a human-readable summary of [trip]'s packing list.
  /// Private notes are excluded by default unless [includeNotes] is true.
  static String formatPackingList(Trip trip, {bool includeNotes = false}) {
    final buffer = StringBuffer()
      ..writeln('${trip.name} — ${trip.destination}')
      ..writeln(
        '${trip.durationDays} ${trip.durationDays == 1 ? 'day' : 'days'} · ${trip.tripType} · ${trip.weather} weather',
      )
      ..writeln(
        'Progress: ${trip.packedCount}/${trip.totalCount} packed (${(trip.progress * 100).round()}%)',
      );

    if (includeNotes && trip.notes.trim().isNotEmpty) {
      buffer
        ..writeln()
        ..writeln('Trip notes: ${trip.notes.trim()}');
    }

    for (final category in AppConstants.categories) {
      final items =
          trip.items.where((item) => item.category == category).toList();
      if (items.isEmpty) continue;
      buffer
        ..writeln()
        ..writeln('[$category]');
      for (final item in items) {
        final mark = item.isPacked ? 'x' : ' ';
        final noteSuffix = (includeNotes && item.notes.trim().isNotEmpty)
            ? ' (${item.notes.trim()})'
            : '';
        buffer.writeln('[$mark] ${item.name} ×${item.quantity}$noteSuffix');
      }
    }

    return buffer.toString().trimRight();
  }

  static Future<void> copyToClipboard(Trip trip, {bool includeNotes = false}) {
    final text = formatPackingList(trip, includeNotes: includeNotes);
    return Clipboard.setData(ClipboardData(text: text));
  }
}
