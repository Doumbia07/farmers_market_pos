import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/farmer.dart';
import '../models/debt.dart';
import '../services/farmer_service.dart';
import '../services/api_client.dart';

final searchFarmerProvider = FutureProvider.family<Farmer?, String>((
  ref,
  query,
) async {
  if (query.isEmpty) return null;
  try {
    final data = await FarmerService.search(query);
    return Farmer.fromJson(data);
  } catch (e) {
    return null;
  }
});

final farmerProfileProvider = FutureProvider.family<Farmer, int>((
  ref,
  id,
) async {
  return await FarmerService.getProfile(id);
});

final farmerDebtsProvider = FutureProvider.family<List<Debt>, int>((
  ref,
  id,
) async {
  return await FarmerService.getDebts(id);
});

// NOUVEAU PROVIDER pour la liste de tous les agriculteurs
final farmersListProvider = FutureProvider<List<Farmer>>((ref) async {
  final response = await ApiClient.get('/farmers');
  final List<dynamic> data = response.data;
  return data.map((json) => Farmer.fromJson(json)).toList();
});
