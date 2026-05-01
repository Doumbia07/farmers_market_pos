class TransactionRequest {
  final int farmerId;
  final String paymentMethod;
  final int? interestRate;
  final List<Item> items;

  TransactionRequest({
    required this.farmerId,
    required this.paymentMethod,
    this.interestRate,
    required this.items,
  });

  Map<String, dynamic> toJson() => {
    'farmer_id': farmerId,
    'payment_method': paymentMethod,
    if (interestRate != null) 'interest_rate': interestRate,
    'items': items.map((i) => i.toJson()).toList(),
  };
}

class Item {
  final int productId;
  final int quantity;

  Item({required this.productId, required this.quantity});

  Map<String, dynamic> toJson() => {
    'product_id': productId,
    'quantity': quantity,
  };
}
