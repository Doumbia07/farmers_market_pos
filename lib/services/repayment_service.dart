import 'api_client.dart';
import '../models/repayment_request.dart';

class RepaymentService {
  static Future<Map<String, dynamic>> record(RepaymentRequest request) async {
    final response = await ApiClient.post('/repayments', request.toJson());
    return response.data;
  }
}
