class ForgottenItem {
  ForgottenItem({
    required this.id,
    required this.tripId,
    required this.name,
    required this.category,
    this.quantity = 1,
    this.isResolved = false,
    this.notes = '',
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now() {
    validate();
  }

  final String id;
  final String tripId;
  final String name;
  final String category;
  final int quantity;
  final bool isResolved;
  final String notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  void validate() {
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'ForgottenItem id must not be empty');
    }
    if (tripId.trim().isEmpty) {
      throw ArgumentError.value(
        tripId,
        'tripId',
        'ForgottenItem tripId must not be empty',
      );
    }
    if (name.trim().isEmpty) {
      throw ArgumentError.value(
        name,
        'name',
        'ForgottenItem name must not be empty',
      );
    }
    if (category.trim().isEmpty) {
      throw ArgumentError.value(
        category,
        'category',
        'ForgottenItem category must not be empty',
      );
    }
    if (quantity < 1) {
      throw ArgumentError.value(
        quantity,
        'quantity',
        'ForgottenItem quantity must be at least 1',
      );
    }
  }

  ForgottenItem copyWith({
    String? id,
    String? tripId,
    String? name,
    String? category,
    int? quantity,
    bool? isResolved,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ForgottenItem(
      id: id ?? this.id,
      tripId: tripId ?? this.tripId,
      name: name ?? this.name,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      isResolved: isResolved ?? this.isResolved,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'tripId': tripId,
        'name': name,
        'category': category,
        'quantity': quantity,
        'isResolved': isResolved,
        'notes': notes,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory ForgottenItem.fromJson(Map<String, dynamic> json) => ForgottenItem(
        id: json['id'] as String,
        tripId: json['tripId'] as String,
        name: json['name'] as String,
        category: json['category'] as String,
        quantity: (json['quantity'] as num?)?.toInt() ?? 1,
        isResolved: json['isResolved'] as bool? ?? false,
        notes: json['notes'] as String? ?? '',
        createdAt: json['createdAt'] != null
            ? DateTime.parse(json['createdAt'] as String)
            : null,
        updatedAt: json['updatedAt'] != null
            ? DateTime.parse(json['updatedAt'] as String)
            : null,
      );
}
