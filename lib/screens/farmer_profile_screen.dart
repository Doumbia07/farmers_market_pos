import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../providers/farmer_provider.dart';
import '../widgets/debt_list_item.dart';
import '../widgets/primary_button.dart';

const _kGreen = Color(0xFF1D9E75);
const _kGreenLight = Color(0xFFE1F5EE);
const _kGreenDark = Color(0xFF085041);

class FarmerProfileScreen extends ConsumerStatefulWidget {
  final int farmerId;
  const FarmerProfileScreen({super.key, required this.farmerId});

  @override
  ConsumerState<FarmerProfileScreen> createState() =>
      _FarmerProfileScreenState();
}

class _FarmerProfileScreenState extends ConsumerState<FarmerProfileScreen> {
  Future<void> _refreshData() async {
    ref.invalidate(farmerProfileProvider(widget.farmerId));
    ref.invalidate(farmerDebtsProvider(widget.farmerId));
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Widget build(BuildContext context) {
    final farmerAsync = ref.watch(farmerProfileProvider(widget.farmerId));
    final debtsAsync = ref.watch(farmerDebtsProvider(widget.farmerId));

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: _kGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text('Profil agriculteur',
            style: TextStyle(fontWeight: FontWeight.w600)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _refreshData,
          ),
        ],
      ),
      body: RefreshIndicator(
        color: _kGreen,
        onRefresh: _refreshData,
        child: farmerAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(child: Text('Erreur: $err')),
          data: (farmer) {
            return Column(
              children: [
                // Carte de profil moderne
                Container(
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Section avatar et nom
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [_kGreenLight, Colors.white],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(24)),
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: _kGreen,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: _kGreen.withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                _initials(
                                    '${farmer.firstname} ${farmer.lastname}'),
                                style: const TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              '${farmer.firstname} ${farmer.lastname}',
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: _kGreenDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: _kGreenLight,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'ID: ${farmer.identifier}',
                                style: const TextStyle(
                                    fontSize: 12, color: _kGreenDark),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Informations
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            _InfoRow(
                                icon: Icons.phone,
                                label: 'Téléphone',
                                value: farmer.phone),
                            const Divider(height: 24),
                            _InfoRow(
                              icon: Icons.account_balance_wallet,
                              label: 'Limite de crédit',
                              value:
                                  '${NumberFormat('#,##0', 'fr_FR').format(farmer.creditLimit)} FCFA',
                            ),
                            const Divider(height: 24),
                            _InfoRow(
                              icon: Icons.warning_amber,
                              label: 'Dette totale',
                              value:
                                  '${NumberFormat('#,##0', 'fr_FR').format(farmer.totalOutstanding)} FCFA',
                              valueColor: farmer.totalOutstanding > 0
                                  ? Colors.red
                                  : _kGreen,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Liste des dettes
                Expanded(
                  child: debtsAsync.when(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    error: (err, _) =>
                        Center(child: Text('Erreur dettes: $err')),
                    data: (debts) {
                      if (debts.isEmpty) {
                        return const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.check_circle,
                                  size: 48, color: _kGreen),
                              SizedBox(height: 8),
                              Text('Aucune dette impayée',
                                  style: TextStyle(
                                      fontSize: 16, color: Colors.grey)),
                            ],
                          ),
                        );
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        itemCount: debts.length,
                        itemBuilder: (_, i) => DebtListItem(
                          debt: debts[i],
                          onTap: () =>
                              context.push('/repay/${widget.farmerId}'),
                        ),
                      );
                    },
                  ),
                ),

                // Boutons d'action
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          onPressed: () =>
                              context.push('/catalog', extra: widget.farmerId),
                          child: const Text('Nouvelle vente'),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: PrimaryButton(
                          onPressed: () =>
                              context.push('/repay/${widget.farmerId}'),
                          child: const Text('Rembourser'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: _kGreen),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(
              fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: valueColor ?? Colors.black87,
          ),
        ),
      ],
    );
  }
}
