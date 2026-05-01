import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartState {
  final List<CartItem> items;
  final String paymentMethod;
  final int? interestRate;

  CartState({
    this.items = const [],
    this.paymentMethod = 'cash',
    this.interestRate,
  });

  int get totalCash => items.fold(0, (sum, item) => sum + item.subtotal);

  int get totalCredit {
    if (paymentMethod == 'credit' && interestRate != null) {
      return (totalCash * (1 + interestRate! / 100)).toInt();
    }
    return totalCash;
  }
}

class CartNotifier extends StateNotifier<CartState> {
  CartNotifier() : super(CartState());

  void addItem(Product product) {
    final existingIndex = state.items.indexWhere(
      (i) => i.productId == product.id,
    );
    if (existingIndex != -1) {
      final updatedItems = List<CartItem>.from(state.items);
      updatedItems[existingIndex].quantity++;
      state = CartState(
        items: updatedItems,
        paymentMethod: state.paymentMethod,
        interestRate: state.interestRate,
      );
    } else {
      state = CartState(
        items: [
          ...state.items,
          CartItem(
            productId: product.id,
            name: product.name,
            priceFcfa: product.priceFcfa,
          ),
        ],
        paymentMethod: state.paymentMethod,
        interestRate: state.interestRate,
      );
    }
  }

  void removeItem(int index) {
    final updatedItems = List<CartItem>.from(state.items);
    updatedItems.removeAt(index);
    state = CartState(
      items: updatedItems,
      paymentMethod: state.paymentMethod,
      interestRate: state.interestRate,
    );
  }

  void updateQuantity(int index, int newQuantity) {
    if (newQuantity <= 0) {
      removeItem(index);
      return;
    }
    final updatedItems = List<CartItem>.from(state.items);
    updatedItems[index].quantity = newQuantity;
    state = CartState(
      items: updatedItems,
      paymentMethod: state.paymentMethod,
      interestRate: state.interestRate,
    );
  }

  void setPaymentMethod(String method) {
    state = CartState(
      items: state.items,
      paymentMethod: method,
      interestRate: method == 'credit' ? 30 : null,
    );
  }

  void setInterestRate(int rate) {
    state = CartState(
      items: state.items,
      paymentMethod: state.paymentMethod,
      interestRate: rate,
    );
  }

  void clearCart() {
    state = CartState();
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  return CartNotifier();
});
