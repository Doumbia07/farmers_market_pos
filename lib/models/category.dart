class Category {
  final int id;
  final String name;
  final int? parentId;
  final List<Category> children;

  Category({
    required this.id,
    required this.name,
    this.parentId,
    this.children = const [],
  });

  factory Category.fromJson(
    Map<String, dynamic> json, {
    List<Category> children = const [],
  }) {
    return Category(
      id: json['id'],
      name: json['name'],
      parentId: json['parent_id'],
      children: children,
    );
  }
}
