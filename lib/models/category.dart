class Category {
  final int? id;
  final String name;
  final String type;
  final bool isCustom;
  final bool isActive;

  const Category({
    this.id,
    required this.name,
    required this.type,
    this.isCustom = false,
    this.isActive = true,
  });
  factory Category.fromMap(Map<String, dynamic> map) {
    return Category(
      id: map['id'] as int?,
      name: map['name'] as String,
      type: map['type'] as String,
      isCustom: map['is_custom'] == 1,
      isActive: map['is_active'] == 1,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'type': type,
      'is_custom': isCustom ? 1 : 0,
      'is_active': isActive ? 1 : 0,
    };
  }
}
