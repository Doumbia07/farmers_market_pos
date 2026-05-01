class Transaction {
  final int id;
  final String farmerName;
  final int amount;
  final String paymentMethod;
  final DateTime timestamp;

  Transaction({
    required this.id,
    required this.farmerName,
    required this.amount,
    required this.paymentMethod,
    required this.timestamp,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      farmerName: json['farmer_name'],
      amount: json['amount'],
      paymentMethod: json['payment_method'],
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
