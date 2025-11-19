import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:strore_app/repository/product_repo.dart';
import 'package:strore_app/service/product_service.dart';

final productServcieProvider = Provider<ProductService>((ref) {
  return ProductService();
});

final productRepoProvider = Provider<ProductRepo>((ref) {
  return ProductRepo(productService: ref.read(productServcieProvider));
});

final currencyServiceProvider = Provider<ProductService>(
  (ref) => ProductService(),
);
