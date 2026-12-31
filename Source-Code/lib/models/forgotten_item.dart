class ForgottenItem {
  ForgottenItem({
    required this.id,
    required this.tripId,
    required this.name,
    required this.category,
    this.tripType = 'Weekend',
    this.destination = '',
    DateTime? forgottenDate,
    this.quantity = 1,
    this.isResolved = false,
    this.notes = '',
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : forgottenDate = forgottenDate ?? createdAt ?? DateTime.now(),
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now() {
    validate();
  }

  final String id;
  final String tripId;
  final String name;
  final String category;
  final String tripType;
  final String destination;
  final DateTime forgottenDate;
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
    String? tripType,
    String? destination,
    DateTime? forgottenDate,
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
      tripType: tripType ?? this.tripType,
      destination: destination ?? this.destination,
      forgottenDate: forgottenDate ?? this.forgottenDate,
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
        'tripType': tripType,
        'destination': destination,
        'forgottenDate': forgottenDate.toIso8601String(),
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
        tripType: json['tripType'] as String? ?? 'Weekend',
        destination: json['destination'] as String? ?? '',
        forgottenDate: json['forgottenDate'] != null
            ? DateTime.parse(json['forgottenDate'] as String)
            : null,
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
