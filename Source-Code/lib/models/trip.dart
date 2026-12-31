import 'packing_item.dart';

class Trip {
  const Trip({
    required this.id,
    required this.name,
    required this.destination,
    required this.startDate,
    required this.endDate,
    this.tripType = 'Weekend',
    this.travelers = 1,
    this.notes = '',
    this.isArchived = false,
    this.items = const [],
  });

  final String id;
  final String name;
  final String destination;
  final DateTime startDate;
  final DateTime endDate;
  final String tripType;
  final int travelers;
  final String notes;
  final bool isArchived;
  final List<PackingItem> items;

  int get packedCount => items.where((i) => i.isPacked).length;
  int get totalCount => items.length;
  double get progress => totalCount == 0 ? 0 : packedCount / totalCount;

  Trip copyWith({
    String? id,
    String? name,
    String? destination,
    DateTime? startDate,
    DateTime? endDate,
    String? tripType,
    int? travelers,
    String? notes,
    bool? isArchived,
    List<PackingItem>? items,
  }) {
    return Trip(
      id: id ?? this.id,
      name: name ?? this.name,
      destination: destination ?? this.destination,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      tripType: tripType ?? this.tripType,
      travelers: travelers ?? this.travelers,
      notes: notes ?? this.notes,
      isArchived: isArchived ?? this.isArchived,
      items: items ?? this.items,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'destination': destination,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'tripType': tripType,
        'travelers': travelers,
        'notes': notes,
        'isArchived': isArchived,
        'items': items.map((e) => e.toJson()).toList(),
      };

  factory Trip.fromJson(Map<String, dynamic> json) => Trip(
        id: json['id'] as String,
        name: json['name'] as String,
        destination: json['destination'] as String,
        startDate: DateTime.parse(json['startDate'] as String),
        endDate: DateTime.parse(json['endDate'] as String),
        tripType: json['tripType'] as String? ?? 'Weekend',
        travelers: (json['travelers'] as num?)?.toInt() ?? 1,
        notes: json['notes'] as String? ?? '',
        isArchived: json['isArchived'] as bool? ?? false,
        items: (json['items'] as List<dynamic>? ?? const [])
            .map((e) => PackingItem.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}
