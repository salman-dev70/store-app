import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:strore_app/controller/cart_controller.dart';
import 'package:strore_app/controller/currency_controller.dart';
import 'package:strore_app/models/product_model.dart';
import 'package:strore_app/utils/string_resources.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  final ProductModel product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  ConsumerState<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Product Details")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Consumer(
          builder: (context, ref, child) {
            final currencyState = ref.watch(currencyProvider);

            final taxAmount = widget.product.price! * 0.20;
            final totalPrice = widget.product.price! + taxAmount;

            // Convert prices to selected currency
            final convertedPrice = currencyState.convertPrice(
              widget.product.price!,
            );
            final convertedTax = currencyState.convertPrice(taxAmount);
            final convertedTotal = currencyState.convertPrice(totalPrice);

            return Column(
              children: [
                // Product Image
                Hero(
                  tag: 'product-image-${widget.product.id}',
                  child: Container(
                    width: double.infinity,
                    height: MediaQuery.of(context).size.height * 0.35,
                    child: Image.network(
                      widget.product.imgUrl!,
                      fit: BoxFit.contain,
                      errorBuilder:
                          (context, error, stackTrace) => Container(
                            color: Colors.grey[300],
                            child: Icon(Icons.error, size: 50),
                          ),
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Product Title
                Text(
                  widget.product.title!,
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.06,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 10),

                // Category
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.product.category!,
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.width * 0.035,
                      color: Colors.blue[800],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // Description
                Text(
                  widget.product.description!,
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.04,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.justify,
                ),

                SizedBox(height: 30),

                // Price Breakdown
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        StringsResource.priceDetail,
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width * 0.045,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 10),

                      _buildPriceRow(
                        context,
                        StringsResource.basePrice,
                        "${currencyState.selectedCurrency} ${convertedPrice.toStringAsFixed(2)}",
                      ),
                      _buildPriceRow(
                        context,
                        StringsResource.tax,
                        "${currencyState.selectedCurrency} ${convertedTax.toStringAsFixed(2)}",
                      ),

                      Divider(),

                      _buildPriceRow(
                        context,
                        StringsResource.totalPrice,
                        "${currencyState.selectedCurrency} ${convertedTotal.toStringAsFixed(2)}",
                        isTotal: true,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 80),
              ],
            );
          },
        ),
      ),
      // Bottom Bar with Add to Cart Button
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.transparent),
        child: Consumer(
          builder: (context, ref, child) {
            final currencyState = ref.watch(currencyProvider);
            final totalPrice = widget.product.price! * 1.20;
            final convertedTotal = currencyState.convertPrice(totalPrice);

            return SizedBox(
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  ref
                      .read(cartProvider.notifier)
                      .addToCart(widget.product, totalPrice);
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text("Added to cart!")));
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  "Add to Cart - ${currencyState.selectedCurrency} ${convertedTotal.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPriceRow(
    BuildContext context,
    String label,
    String value, {
    bool isTotal = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.035,
              color: isTotal ? Colors.black : Colors.grey[700],
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.035,
              color: isTotal ? Colors.green[700] : Colors.grey[700],
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
