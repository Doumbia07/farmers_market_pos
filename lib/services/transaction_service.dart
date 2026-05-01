import 'api_client.dart';
import '../models/transaction_request.dart';
import '../models/recent_transaction.dart';
import '../models/transaction.dart';

class TransactionService {
  static Future<Map<String, dynamic>> create(TransactionRequest request) async {
    final response = await ApiClient.post('/transactions', request.toJson());
    return response.data;
  }

  static Future<List<RecentTransaction>> getRecentTransactions(
      {int limit = 5}) async {
    final response = await ApiClient.get('/recent-transactions?limit=$limit');
    final List<dynamic> data = response.data;
    return data.map((json) => RecentTransaction.fromJson(json)).toList();
  }

  static Future<List<Transaction>> getAllTransactions() async {
    final response = await ApiClient.get('/transactions');
    final List<dynamic> data = response.data;
    return data.map((json) => Transaction.fromJson(json)).toList();
  }
}
