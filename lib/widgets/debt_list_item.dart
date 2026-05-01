import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/debt.dart';

class DebtListItem extends StatelessWidget {
  final Debt debt;
  final VoidCallback? onTap;

  const DebtListItem({
    super.key,
    required this.debt,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        onTap: onTap,
        title: Text(
          'Dette restante: ${NumberFormat('#,##0', 'fr_FR').format(debt.remainingAmount)} FCFA',
        ),
        subtitle: Text(
          'Initiale: ${debt.initialAmount} FCFA | Date: ${DateFormat.yMMMd().format(debt.createdAt)}',
        ),
      ),
    );
  }
}
