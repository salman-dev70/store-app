// providers/cart_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:strore_app/models/cart_model.dart';
import 'package:strore_app/models/product_model.dart';

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  // Add to cart
  void addToCart(ProductModel product, double unitPriceWithTax) {
    final existingIndex = state.indexWhere(
      (item) => item.product.id == product.id,
    );

    if (existingIndex != -1) {
      // Product already in cart, increase quantity
      final updatedCart =
          state.map((item) {
            if (item.product.id == product.id) {
              return item.copyWith(quantity: item.quantity + 1);
            }
            return item;
          }).toList();
      state = updatedCart;
    } else {
      // New product
      state = [
        ...state,
        CartItem(product: product, unitPriceWithTax: unitPriceWithTax),
      ];
    }
  }

  // Remove from cart
  void removeFromCart(String productId) {
    state =
        state.where((item) => item.product.id.toString() != productId).toList();
  }

  // Update quantity
  void updateQuantity(String productId, int newQuantity) {
    if (newQuantity <= 0) {
      removeFromCart(productId);
      return;
    }

    final updatedCart =
        state.map((item) {
          if (item.product.id.toString() == productId) {
            return item.copyWith(quantity: newQuantity);
          }
          return item;
        }).toList();

    state = updatedCart; // State update karo
  }

  // Clear cart
  void clearCart() {
    state = [];
  }

  // Get total items count (for badge)
  int get totalItems {
    return state.fold(0, (sum, item) => sum + item.quantity);
  }

  // Get total price
  double get totalPrice {
    return state.fold(0.0, (sum, item) => sum + item.totalPrice);
  }
}
