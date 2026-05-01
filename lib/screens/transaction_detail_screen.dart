import 'package:flutter/material.dart';

// ─── Couleurs identiques au reste de l'application
const _kGreen = Color(0xFF1D9E75);
const _kGreenLight = Color(0xFFE1F5EE);
const _kGreenDark = Color(0xFF085041);
const _kAmber = Color(0xFFBA7517);
const _kAmberLight = Color(0xFFFAEEDA);

class TransactionDetailScreen extends StatelessWidget {
  final dynamic transaction;

  const TransactionDetailScreen({
    super.key,
    required this.transaction,
  });

  @override
  Widget build(BuildContext context) {
    final isCash = transaction.paymentMethod == 'cash';
    final amountFormatted = _formatAmount(transaction.amount);
    final dateFormatted = _formatDate(transaction.timestamp);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: _kGreen,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Détail de la transaction',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Carte principale
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: isCash ? _kGreenLight : _kAmberLight,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            isCash ? Icons.payments : Icons.credit_card,
                            color: isCash ? _kGreenDark : _kAmber,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                transaction.farmerName,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Chip(
                                label: Text(
                                  isCash ? 'Cash' : 'Crédit',
                                  style: TextStyle(
                                    color: isCash ? _kGreenDark : _kAmber,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                backgroundColor:
                                    isCash ? _kGreenLight : _kAmberLight,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 32),
                    _InfoRow(
                      icon: Icons.numbers,
                      label: 'ID de la transaction',
                      value: '${transaction.id}',
                    ),
                    const SizedBox(height: 12),
                    _InfoRow(
                      icon: Icons.attach_money,
                      label: 'Montant',
                      value: '$amountFormatted FCFA',
                    ),
                    const SizedBox(height: 12),
                    _InfoRow(
                      icon: Icons.calendar_today,
                      label: 'Date',
                      value: dateFormatted,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatAmount(dynamic amount) {
    final n =
        (amount is num) ? amount.toInt() : int.tryParse(amount.toString()) ?? 0;
    return n.toString().replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+$)'),
          (m) => '${m[1]} ',
        );
  }

  String _formatDate(dynamic timestamp) {
    if (timestamp is DateTime) {
      final now = DateTime.now();
      final diff = now.difference(timestamp);
      if (diff.inMinutes < 60) return 'il y a ${diff.inMinutes} min';
      if (diff.inHours < 24) return 'il y a ${diff.inHours}h';
      if (diff.inDays == 1) return 'hier';
      return '${timestamp.day}/${timestamp.month}/${timestamp.year}';
    } else if (timestamp is String) {
      try {
        final dt = DateTime.parse(timestamp);
        return _formatDate(dt);
      } catch (_) {
        return timestamp;
      }
    }
    return timestamp.toString();
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey.shade600),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}
