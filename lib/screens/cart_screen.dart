import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/cart_provider.dart';
import '../providers/farmer_provider.dart';
import '../services/transaction_service.dart';
import '../models/transaction_request.dart';
import '../widgets/cart_item_row.dart';
import '../widgets/primary_button.dart';

// ─── Brand colors
const _kGreen = Color(0xFF1D9E75);
const _kGreenLight = Color(0xFFE1F5EE);
const _kGreenDark = Color(0xFF085041);
const _kAmber = Color(0xFFBA7517);
const _kAmberLight = Color(0xFFFAEEDA);
const _kRed = Color(0xFFE24B4A);

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  final _interestController = TextEditingController();
  int? _selectedFarmerId;
  bool _isLoading = false;

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: _kRed,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: _kGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Future<void> _checkout() async {
    if (_selectedFarmerId == null) {
      _showError('Veuillez sélectionner un agriculteur');
      return;
    }
    final cartState = ref.read(cartProvider);
    if (cartState.items.isEmpty) {
      _showError('Panier vide');
      return;
    }
    if (cartState.paymentMethod == 'credit' && cartState.interestRate == null) {
      _showError('Entrez le taux d\'intérêt');
      return;
    }
    setState(() => _isLoading = true);
    try {
      final request = TransactionRequest(
        farmerId: _selectedFarmerId!,
        paymentMethod: cartState.paymentMethod,
        interestRate: cartState.interestRate,
        items: cartState.items
            .map((item) =>
                Item(productId: item.productId, quantity: item.quantity))
            .toList(),
      );
      await TransactionService.create(request);
      ref.read(cartProvider.notifier).clearCart();
      if (mounted) {
        _showSuccess('Transaction effectuée');
        context.pop();
      }
    } catch (e) {
      _showError('Erreur: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartState = ref.watch(cartProvider);
    final farmersAsync = ref.watch(farmersListProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: _kGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        title:
            const Text('Panier', style: TextStyle(fontWeight: FontWeight.w600)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: cartState.items.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shopping_cart_outlined,
                            size: 80, color: Colors.grey),
                        SizedBox(height: 16),
                        Text('Votre panier est vide',
                            style: TextStyle(fontSize: 16, color: Colors.grey)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: cartState.items.length,
                    itemBuilder: (_, i) => CartItemRow(
                      item: cartState.items[i],
                      onQuantityChanged: (newQty) => ref
                          .read(cartProvider.notifier)
                          .updateQuantity(i, newQty),
                      onRemove: () =>
                          ref.read(cartProvider.notifier).removeItem(i),
                    ),
                  ),
          ),
          if (cartState.items.isNotEmpty)
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Lignes de montant
                  _buildSummaryRow('Total cash', '${cartState.totalCash} FCFA'),
                  if (cartState.paymentMethod == 'credit') ...[
                    const SizedBox(height: 8),
                    _buildSummaryRow(
                        'Taux d\'intérêt', '${cartState.interestRate}%',
                        isGreen: false),
                    const Divider(height: 24),
                    _buildSummaryRow(
                      'Total crédit',
                      '${cartState.totalCredit} FCFA',
                      isBold: true,
                      isRed: true,
                    ),
                  ],
                  const SizedBox(height: 16),

                  // Sélection agriculteur
                  farmersAsync.when(
                    loading: () => const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                    error: (err, _) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Text('Erreur: $err',
                          style: const TextStyle(color: _kRed)),
                    ),
                    data: (farmers) => DropdownButtonFormField<int>(
                      decoration: InputDecoration(
                        labelText: 'Agriculteur',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                      ),
                      value: _selectedFarmerId,
                      isExpanded: true,
                      items: [
                        const DropdownMenuItem(
                          value: null,
                          child: Text('Sélectionner un agriculteur'),
                        ),
                        ...farmers.map((farmer) => DropdownMenuItem(
                              value: farmer.id,
                              child: Text(
                                  '${farmer.firstname} ${farmer.lastname} (${farmer.identifier})'),
                            )),
                      ],
                      onChanged: (value) =>
                          setState(() => _selectedFarmerId = value),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Mode de paiement
                  SegmentedButton<String>(
                    style: SegmentedButton.styleFrom(
                      selectedBackgroundColor: _kGreen,
                      selectedForegroundColor: Colors.white,
                    ),
                    segments: const [
                      ButtonSegment(value: 'cash', label: Text('Espèces')),
                      ButtonSegment(value: 'credit', label: Text('Crédit')),
                    ],
                    selected: {cartState.paymentMethod},
                    onSelectionChanged: (set) {
                      final method = set.first;
                      ref.read(cartProvider.notifier).setPaymentMethod(method);
                    },
                  ),
                  if (cartState.paymentMethod == 'credit') ...[
                    const SizedBox(height: 12),
                    TextField(
                      controller: _interestController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: 'Taux d\'intérêt (%)',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 12),
                      ),
                      onChanged: (value) => ref
                          .read(cartProvider.notifier)
                          .setInterestRate(int.tryParse(value) ?? 0),
                    ),
                  ],
                  const SizedBox(height: 20),
                  PrimaryButton(
                    onPressed: _isLoading ? null : _checkout,
                    child: _isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Text('Valider la transaction'),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value,
      {bool isBold = false, bool isRed = false, bool isGreen = true}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isRed ? _kRed : (isGreen ? _kGreenDark : Colors.black87),
          ),
        ),
      ],
    );
  }
}
