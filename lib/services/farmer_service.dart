import 'api_client.dart';
import '../models/farmer.dart';
import '../models/debt.dart';

class FarmerService {
  static Future<Map<String, dynamic>> search(String query) async {
    final response = await ApiClient.get('/farmers/search?q=$query');
    return response.data;
  }

  static Future<Farmer> create(Map<String, dynamic> data) async {
    final response = await ApiClient.post('/farmers', data);
    return Farmer.fromJson(response.data);
  }

  static Future<Farmer> getProfile(int id) async {
    final response = await ApiClient.get('/farmers/$id');
    return Farmer.fromJson(response.data);
  }

  static Future<List<Debt>> getDebts(int farmerId) async {
    final response = await ApiClient.get('/farmers/$farmerId/debts');
    final List<dynamic> debtsJson = response.data['debts'];
    return debtsJson.map((json) => Debt.fromJson(json)).toList();
  }
}
