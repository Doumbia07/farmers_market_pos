import 'package:connectivity_plus/connectivity_plus.dart';
import '../offline/local_storage_service.dart';
import 'transaction_service.dart';
import '../models/transaction_request.dart';

class OfflineSyncService {
  static Future<void> syncPendingTransactions() async {
    final List<ConnectivityResult> connectivityResult = await Connectivity()
        .checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      return; // Pas de réseau
    }

    final transactions = await LocalStorageService.getOfflineTransactions();
    for (var tx in transactions) {
      try {
        final request = TransactionRequest(
          farmerId: tx['farmer_id'],
          paymentMethod: tx['payment_method'],
          interestRate: tx['interest_rate'],
          items: (tx['items'] as List)
              .map(
                (item) => Item(
                  productId: item['product_id'],
                  quantity: item['quantity'],
                ),
              )
              .toList(),
        );
        await TransactionService.create(request);
      } catch (e) {
        // Conserver pour réessayer plus tard
      }
    }
    await LocalStorageService.clearOfflineTransactions();
  }
}
