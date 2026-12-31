class PackingItem {
  const PackingItem({
    required this.id,
    required this.name,
    required this.category,
    this.quantity = 1,
    this.isPacked = false,
    this.isEssential = false,
    this.notes = '',
  });

  final String id;
  final String name;
  final String category;
  final int quantity;
  final bool isPacked;
  final bool isEssential;
  final String notes;

  PackingItem copyWith({
    String? id,
    String? name,
    String? category,
    int? quantity,
    bool? isPacked,
    bool? isEssential,
    String? notes,
  }) {
    return PackingItem(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      quantity: quantity ?? this.quantity,
      isPacked: isPacked ?? this.isPacked,
      isEssential: isEssential ?? this.isEssential,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'category': category,
        'quantity': quantity,
        'isPacked': isPacked,
        'isEssential': isEssential,
        'notes': notes,
      };

  factory PackingItem.fromJson(Map<String, dynamic> json) => PackingItem(
        id: json['id'] as String,
        name: json['name'] as String,
        category: json['category'] as String,
        quantity: (json['quantity'] as num?)?.toInt() ?? 1,
        isPacked: json['isPacked'] as bool? ?? false,
        isEssential: json['isEssential'] as bool? ?? false,
        notes: json['notes'] as String? ?? '',
      );
}
