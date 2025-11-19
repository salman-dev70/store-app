// screens/cart_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:strore_app/controller/cart_controller.dart';
import 'package:strore_app/controller/currency_controller.dart';
import 'package:strore_app/models/cart_model.dart';
import 'package:strore_app/utils/string_resources.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Cart"),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_sweep),
            onPressed: () {
              ref.read(cartProvider.notifier).clearCart();
            },
          ),
        ],
      ),
      body: Consumer(
        builder: (context, ref, child) {
          final cartItems = ref.watch(cartProvider);
          return _buildBody(cartItems);
        },
      ),
    );
  }

  Widget _buildBody(List<CartItem> cartItems) {
    if (cartItems.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey),
            SizedBox(height: 20),
            Text(
              "Your cart is empty",
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            itemCount: cartItems.length,
            itemBuilder: (context, index) {
              final item = cartItems[index];
              return Consumer(
                builder: (context, ref, child) {
                  final currencyState = ref.watch(currencyProvider);
                  final convertedUnitPrice = currencyState.convertPrice(
                    item.unitPriceWithTax,
                  );
                  final convertedItemTotal = currencyState.convertPrice(
                    item.totalPrice,
                  );

                  return Dismissible(
                    key: Key(item.product.id.toString()),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: EdgeInsets.only(right: 20),
                      child: Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (direction) {
                      ref
                          .read(cartProvider.notifier)
                          .removeFromCart(item.product.id.toString());
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Item removed from cart")),
                      );
                    },
                    child: Card(
                      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        leading: Image.network(
                          item.product.imgUrl!,
                          width: 50,
                          height: 50,
                        ),
                        title: Text(item.product.title!),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${currencyState.selectedCurrency} ${convertedUnitPrice.toStringAsFixed(2)} each",
                            ),
                            Text(
                              "Total: ${currencyState.selectedCurrency} ${convertedItemTotal.toStringAsFixed(2)}",
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(Icons.remove),
                              onPressed: () {
                                if (item.quantity > 1) {
                                  ref
                                      .read(cartProvider.notifier)
                                      .updateQuantity(
                                        item.product.id.toString(),
                                        item.quantity - 1,
                                      );
                                } else {
                                  ref
                                      .read(cartProvider.notifier)
                                      .removeFromCart(
                                        item.product.id.toString(),
                                      );
                                }
                              },
                            ),
                            Text(item.quantity.toString()),
                            IconButton(
                              icon: Icon(Icons.add),
                              onPressed: () {
                                ref
                                    .read(cartProvider.notifier)
                                    .updateQuantity(
                                      item.product.id.toString(),
                                      item.quantity + 1,
                                    );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),

        // Total Price Section
        Consumer(
          builder: (context, ref, child) {
            final currencyState = ref.watch(currencyProvider);
            final totalCartPrice = cartItems.fold(
              0.0,
              (sum, item) => sum + item.totalPrice,
            );
            final convertedTotal = currencyState.convertPrice(totalCartPrice);
            final totalItemsCount = cartItems.fold(
              0,
              (sum, item) => sum + item.quantity,
            );

            return Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                border: Border(top: BorderSide(color: Colors.grey)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total Items:", style: TextStyle(fontSize: 16)),
                      Text(
                        totalItemsCount.toString(),
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total Price:",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "${currencyState.selectedCurrency} ${convertedTotal.toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        ),

        // Checkout Button
        Padding(
          padding: EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ref.read(cartProvider.notifier).clearCart();
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text("Your order is placed")));
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(
                StringsResource.placeOrder,
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width * 0.045,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
