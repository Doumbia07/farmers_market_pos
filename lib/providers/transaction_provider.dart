import 'package:farmers_market_pos/models/transaction.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/transaction_service.dart';
import '../models/recent_transaction.dart';

final recentTransactionsProvider =
    FutureProvider<List<RecentTransaction>>((ref) async {
  return await TransactionService.getRecentTransactions(limit: 5);
});

final allTransactionsProvider = FutureProvider<List<Transaction>>((ref) async {
  return await TransactionService.getAllTransactions();
});
