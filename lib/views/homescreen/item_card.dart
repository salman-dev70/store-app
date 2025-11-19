import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:strore_app/controller/currency_controller.dart';
import 'package:strore_app/models/product_model.dart';
import 'package:strore_app/views/productdetailscreem/product_detail.dart';

class ProductItem extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onNavigateAway;

  const ProductItem({super.key, required this.product, this.onNavigateAway});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          onTap: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProductDetailScreen(product: product),
              ),
            );

            WidgetsBinding.instance.addPostFrameCallback((_) {
              FocusManager.instance.primaryFocus?.unfocus();
              onNavigateAway?.call();
            });
          },
          child: Card(
            child: Column(
              children: [
                // Image Section
                Expanded(
                  flex: 3,
                  child: Hero(
                    tag: 'product-image-${product.id}',

                    child: Container(
                      width: double.infinity,
                      child: Image.network(
                        product.imgUrl!,
                        fit: BoxFit.fill,
                        errorBuilder:
                            (context, error, stackTrace) => Container(
                              color: Colors.grey[300],
                              child: Icon(Icons.error),
                            ),
                      ),
                    ),
                  ),
                ),

                // Content Section
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Title
                        Text(
                          product.title!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: constraints.maxWidth * 0.08,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        // Price
                        Consumer(
                          builder: (context, ref, child) {
                            final currencyState = ref.watch(currencyProvider);
                            final convertedPrice = currencyState.convertPrice(
                              product.price!,
                            );
                            return Text(
                              '${currencyState.selectedCurrency} ${convertedPrice.toStringAsFixed(2)}',
                              style: TextStyle(color: Colors.green),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
