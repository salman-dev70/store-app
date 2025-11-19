// models/cart_model.dart
import 'package:strore_app/models/product_model.dart';

class CartItem {
  final ProductModel product;
  final int quantity;
  final double unitPriceWithTax;

  CartItem({
    required this.product,
    this.quantity = 1,
    required this.unitPriceWithTax,
  });

  CartItem copyWith({
    ProductModel? product,
    int? quantity,
    double? unitPriceWithTax,
  }) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      unitPriceWithTax: unitPriceWithTax ?? this.unitPriceWithTax,
    );
  }

  double get totalPrice => unitPriceWithTax * quantity;
}
