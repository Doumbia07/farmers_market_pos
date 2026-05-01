class Debt {
  final int id;
  final int transactionId;
  final int initialAmount;
  final int remainingAmount;
  final DateTime createdAt;

  Debt({
    required this.id,
    required this.transactionId,
    required this.initialAmount,
    required this.remainingAmount,
    required this.createdAt,
  });

  factory Debt.fromJson(Map<String, dynamic> json) {
    return Debt(
      id: json['id'],
      transactionId: json['transaction_id'],
      initialAmount: json['initial_amount'],
      remainingAmount: json['remaining_amount'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
