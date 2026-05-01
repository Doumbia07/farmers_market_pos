import 'package:hive_flutter/hive_flutter.dart';
import 'dart:convert';

class LocalStorageService {
  static const String offlineTxBox = 'offline_transactions';
  static const String cachedProductsBox = 'cached_products';
  static const String cachedFarmersBox = 'cached_farmers';

  static Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(offlineTxBox);
    await Hive.openBox(cachedProductsBox);
    await Hive.openBox(cachedFarmersBox);
  }

  static Future<void> addOfflineTransaction(
    Map<String, dynamic> transaction,
  ) async {
    final box = Hive.box(offlineTxBox);
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    await box.put(id, jsonEncode(transaction));
  }

  static Future<List<Map<String, dynamic>>> getOfflineTransactions() async {
    final box = Hive.box(offlineTxBox);
    final list = <Map<String, dynamic>>[];
    for (var key in box.keys) {
      final jsonStr = box.get(key) as String;
      list.add(jsonDecode(jsonStr));
    }
    return list;
  }

  static Future<void> removeOfflineTransaction(String key) async {
    final box = Hive.box(offlineTxBox);
    await box.delete(key);
  }

  static Future<void> clearOfflineTransactions() async {
    final box = Hive.box(offlineTxBox);
    await box.clear();
  }

  // Cache produits
  static Future<void> cacheProducts(List<dynamic> products) async {
    final box = Hive.box(cachedProductsBox);
    await box.put('products', jsonEncode(products));
  }

  static Future<List<dynamic>?> getCachedProducts() async {
    final box = Hive.box(cachedProductsBox);
    final data = box.get('products');
    if (data != null) {
      return jsonDecode(data);
    }
    return null;
  }

  // Cache agriculteurs (recherche récente)
  static Future<void> cacheFarmers(List<dynamic> farmers) async {
    final box = Hive.box(cachedFarmersBox);
    await box.put('farmers', jsonEncode(farmers));
  }

  static Future<List<dynamic>?> getCachedFarmers() async {
    final box = Hive.box(cachedFarmersBox);
    final data = box.get('farmers');
    if (data != null) {
      return jsonDecode(data);
    }
    return null;
  }
}
