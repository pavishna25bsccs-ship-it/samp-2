import 'packing_item.dart';

class PackingTemplate {
  PackingTemplate({
    required this.id,
    required this.name,
    required this.tripType,
    this.description = '',
    this.isBuiltIn = false,
    this.items = const [],
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now() {
    validate();
  }

  final String id;
  final String name;
  final String tripType;
  final String description;
  final bool isBuiltIn;
  final List<PackingItem> items;
  final DateTime createdAt;
  final DateTime updatedAt;

  void validate() {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'Template id must not be empty');
    }
    if (name.trim().isEmpty) {
      throw ArgumentError.value(
        name,
        'name',
        'Template name must not be empty',
      );
    }
    if (tripType.trim().isEmpty) {
      throw ArgumentError.value(
        tripType,
        'tripType',
        'Template tripType must not be empty',
      );
    }
  }

  PackingTemplate copyWith({
    String? id,
    String? name,
    String? tripType,
    String? description,
    bool? isBuiltIn,
    List<PackingItem>? items,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PackingTemplate(
      id: id ?? this.id,
      name: name ?? this.name,
      tripType: tripType ?? this.tripType,
      description: description ?? this.description,
      isBuiltIn: isBuiltIn ?? this.isBuiltIn,
      items: items ?? this.items,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'tripType': tripType,
        'description': description,
        'isBuiltIn': isBuiltIn,
        'items': items.map((e) => e.toJson()).toList(),
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory PackingTemplate.fromJson(Map<String, dynamic> json) =>
      PackingTemplate(
        id: json['id'] as String,
        name: json['name'] as String,
        tripType: json['tripType'] as String,
        description: json['description'] as String? ?? '',
        isBuiltIn: json['isBuiltIn'] as bool? ?? false,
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
