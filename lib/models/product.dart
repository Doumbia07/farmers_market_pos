class Product {
  final int id;
  final String name;
  final String description;
  final int priceFcfa;
  final int categoryId;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.priceFcfa,
    required this.categoryId,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      priceFcfa: json['price_fcfa'],
      categoryId: json['category_id'],
    );
  }
}
