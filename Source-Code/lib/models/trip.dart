import 'packing_item.dart';

class Trip {
  Trip({
    required this.id,
    required this.name,
    required this.destination,
    required this.startDate,
    required this.endDate,
    this.weather = 'Moderate',
    this.tripType = 'Weekend',
    this.travelers = 1,
    this.notes = '',
    this.isArchived = false,
    this.items = const [],
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now() {
    validate();
  }

  final String id;
  final String name;
  final String destination;
  final DateTime startDate;
  final DateTime endDate;
  final String weather;
  final String tripType;
  final int travelers;
  final String notes;
  final bool isArchived;
  final List<PackingItem> items;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Inclusive trip duration in days.
  int get durationDays => endDate.difference(startDate).inDays + 1;

  int get packedCount => items.where((i) => i.isPacked).length;
  int get totalCount => items.length;
  double get progress => totalCount == 0 ? 0 : packedCount / totalCount;

  void validate() {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'Trip id must not be empty');
    }
    if (name.trim().isEmpty) {
      throw ArgumentError.value(name, 'name', 'Trip name must not be empty');
    }
    if (destination.trim().isEmpty) {
      throw ArgumentError.value(
        destination,
        'destination',
        'Trip destination must not be empty',
      );
    }
    if (endDate.isBefore(startDate)) {
      throw ArgumentError.value(
        endDate,
        'endDate',
        'Trip endDate cannot be before startDate',
      );
    }
    if (weather.trim().isEmpty) {
      throw ArgumentError.value(
        weather,
        'weather',
        'Trip weather must not be empty',
      );
    }
    if (travelers < 1) {
      throw ArgumentError.value(
        travelers,
        'travelers',
        'Trip travelers must be at least 1',
      );
    }
  }

  Trip copyWith({
    String? id,
    String? name,
    String? destination,
    DateTime? startDate,
    DateTime? endDate,
    String? weather,
    String? tripType,
    int? travelers,
    String? notes,
    bool? isArchived,
    List<PackingItem>? items,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Trip(
      id: id ?? this.id,
      name: name ?? this.name,
      destination: destination ?? this.destination,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      weather: weather ?? this.weather,
      tripType: tripType ?? this.tripType,
      travelers: travelers ?? this.travelers,
      notes: notes ?? this.notes,
      isArchived: isArchived ?? this.isArchived,
      items: items ?? this.items,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'destination': destination,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'durationDays': durationDays,
        'weather': weather,
        'tripType': tripType,
        'travelers': travelers,
        'notes': notes,
        'isArchived': isArchived,
        'items': items.map((e) => e.toJson()).toList(),
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory Trip.fromJson(Map<String, dynamic> json) => Trip(
        id: json['id'] as String,
        name: json['name'] as String,
        destination: json['destination'] as String,
        startDate: DateTime.parse(json['startDate'] as String),
        endDate: DateTime.parse(json['endDate'] as String),
        weather: json['weather'] as String? ?? 'Moderate',
        tripType: json['tripType'] as String? ?? 'Weekend',
        travelers: (json['travelers'] as num?)?.toInt() ?? 1,
        notes: json['notes'] as String? ?? '',
        isArchived: json['isArchived'] as bool? ?? false,
        items: (json['items'] as List<dynamic>? ?? const [])
            .map((e) => PackingItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        createdAt: json['createdAt'] != null
            ? DateTime.parse(json['createdAt'] as String)
            : null,
        updatedAt: json['updatedAt'] != null
            ? DateTime.parse(json['updatedAt'] as String)
            : null,
      );
}
