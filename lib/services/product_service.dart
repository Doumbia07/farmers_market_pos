import 'api_client.dart';
import '../models/category.dart';
import '../models/product.dart';

class ProductService {
  static Future<List<Category>> getCategories() async {
    final response = await ApiClient.get('/categories');
    final List<dynamic> jsonList = response.data;
    // Construire l'arborescence
    Map<int, Category> categoryMap = {};
    for (var json in jsonList) {
      final cat = Category.fromJson(json);
      categoryMap[cat.id] = cat;
    }
    List<Category> roots = [];
    for (var cat in categoryMap.values) {
      if (cat.parentId == null) {
        roots.add(cat);
      } else {
        categoryMap[cat.parentId]?.children.add(cat);
      }
    }
    return roots;
  }

  static Future<List<Product>> getProductsByCategory(int categoryId) async {
    final response = await ApiClient.get('/products?category_id=$categoryId');
    final List<dynamic> jsonList = response.data;
    return jsonList.map((json) => Product.fromJson(json)).toList();
  }
}
