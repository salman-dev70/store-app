import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:strore_app/controller/cart_controller.dart';
import 'package:strore_app/controller/currency_controller.dart';
import 'package:strore_app/controller/product_controller.dart';
import 'package:strore_app/models/product_model.dart';
import 'package:strore_app/views/cart%20screen/cart_screen.dart';
import 'package:strore_app/views/homescreen/item_card.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  OverlayEntry? _overlayEntry;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(productProvider.notifier).getProducts();
      ref.read(currencyProvider.notifier).loadExchangeRates();
    });
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    _searchController.dispose();
    _searchFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    print("home screen build");
    return Scaffold(
      appBar: AppBar(
        title: Text("My Store"),
        actions: [
          Consumer(
            builder: (context, ref, child) {
              final currencyState = ref.watch(currencyProvider);

              return Stack(
                children: [
                  DropdownButton<String>(
                    value: currencyState.selectedCurrency,
                    items:
                        currencyState.availableCurrencies?.map((
                          String currency,
                        ) {
                          return DropdownMenuItem<String>(
                            value: currency,
                            child: Text(currency),
                          );
                        }).toList(),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        ref
                            .read(currencyProvider.notifier)
                            .changeCurrency(newValue);
                      }
                    },
                  ),

                  // Currency Badge
                ],
              );
            },
          ),

          // Cart Icon with Badge
          Consumer(
            builder: (context, ref, child) {
              final cartItems = ref.watch(cartProvider);
              final totalItems = cartItems.fold(
                0,
                (sum, item) => sum + item.quantity,
              );

              return Stack(
                children: [
                  IconButton(
                    icon: Icon(Icons.shopping_cart),
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CartScreen()),
                      );
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        FocusManager.instance.primaryFocus?.unfocus();

                        // Clear search controller text
                        _searchController.clear();
                      });
                    },
                  ),
                  if (totalItems > 0)
                    Positioned(
                      right: 8,
                      top: 8,
                      child: CircleAvatar(
                        backgroundColor: Colors.red,
                        radius: 8,
                        child: Text(
                          totalItems.toString(),
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),

      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: RefreshIndicator(
          onRefresh: () async {
            ref.read(productProvider.notifier).getProducts();
          },
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: TextField(
                  autofocus: false,

                  focusNode: _searchFocusNode,
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: "Search products...",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.grey[100],
                  ),
                  onChanged: (value) {
                    if (value.isEmpty) {
                      ref.read(productProvider.notifier).getProducts();
                    } else {
                      ref.read(productProvider.notifier).searchProducts(value);
                    }
                  },
                ),
              ),

              Expanded(
                child: Consumer(
                  builder: (context, ref, child) {
                    final productState = ref.watch(productProvider);
                    return switch (productState) {
                      LoadingState() => Center(
                        child: CircularProgressIndicator(),
                      ),
                      LoadedState(:final products) => GridView.builder(
                        padding: EdgeInsets.all(16),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount:
                              MediaQuery.of(context).size.width > 600 ? 3 : 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.65,
                        ),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return ProductItem(
                            product: product,
                            onNavigateAway: () {
                              _searchController.clear();
                            },
                          );
                        },
                      ),
                      ErrorState(:final message) => Center(
                        child: Text(message!),
                      ),
                      _ => SizedBox(),
                    };
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
