class RecentTransaction {
  final int id;
  final String farmerName;
  final int amount;
  final String paymentMethod;
  final String timestamp;

  RecentTransaction({
    required this.id,
    required this.farmerName,
    required this.amount,
    required this.paymentMethod,
    required this.timestamp,
  });

  factory RecentTransaction.fromJson(Map<String, dynamic> json) {
    return RecentTransaction(
      id: json['id'],
      farmerName: json['farmer_name'],
      amount: json['amount'],
      paymentMethod: json['payment_method'],
      timestamp: json['timestamp'],
    );
  }
}
