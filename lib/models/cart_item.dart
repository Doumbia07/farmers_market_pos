class CartItem {
  final int productId;
  final String name;
  final int priceFcfa;
  int quantity;

  CartItem({
    required this.productId,
    required this.name,
    required this.priceFcfa,
    this.quantity = 1,
  });

  int get subtotal => priceFcfa * quantity;
}
