import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import '../services/repayment_service.dart';
import '../models/repayment_request.dart';
import '../widgets/input_field.dart';
import '../widgets/primary_button.dart';
import '../providers/farmer_provider.dart';

const _kGreen = Color(0xFF1D9E75);
const _kGreenLight = Color(0xFFE1F5EE);
const _kGreenDark = Color(0xFF085041);

class RepaymentScreen extends ConsumerStatefulWidget {
  final int farmerId;
  const RepaymentScreen({super.key, required this.farmerId});

  @override
  ConsumerState<RepaymentScreen> createState() => _RepaymentScreenState();
}

class _RepaymentScreenState extends ConsumerState<RepaymentScreen> {
  final _kgController = TextEditingController();
  final _rateController = TextEditingController();
  bool _isLoading = false;

  Future<void> _submit() async {
    final kg = int.tryParse(_kgController.text);
    final rate = int.tryParse(_rateController.text);
    if (kg == null || rate == null || kg <= 0 || rate <= 0) {
      Fluttertoast.showToast(msg: 'Valeurs invalides');
      return;
    }
    setState(() => _isLoading = true);
    try {
      final request = RepaymentRequest(
        farmerId: widget.farmerId,
        kgReceived: kg,
        commodityRate: rate,
      );
      final result = await RepaymentService.record(request);
      if (mounted) {
        ref.invalidate(farmerProfileProvider(widget.farmerId));
        ref.invalidate(farmerDebtsProvider(widget.farmerId));
        Fluttertoast.showToast(
            msg:
                'Remboursement effectué : ${result['fcfa_value']} FCFA appliqués');
        context.pop();
      }
    } catch (e) {
      Fluttertoast.showToast(msg: 'Erreur: ${e.toString()}');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: _kGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text('Remboursement'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(
                    Icons.monetization_on,
                    size: 48,
                    color: _kGreen,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Enregistrer un remboursement',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'L’agriculteur rembourse sa dette avec des produits agricoles.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  InputField(
                    controller: _kgController,
                    label: 'Kg reçus',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  InputField(
                    controller: _rateController,
                    label: 'Taux (FCFA/kg)',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 24),
                  PrimaryButton(
                    onPressed: _isLoading ? null : _submit,
                    child: _isLoading
                        ? const CircularProgressIndicator()
                        : const Text('Confirmer le remboursement'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Le remboursement suit la règle FIFO : la plus ancienne dette est soldée en premier.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
            ),
          ],
        ),
      ),
    );
  }
}
