import 'package:flutter_riverpod/legacy.dart';
import 'package:strore_app/models/product_model.dart';
import 'package:strore_app/providers/providers_objects.dart';
import 'package:strore_app/repository/product_repo.dart';

final productProvider = StateNotifierProvider<ProductNotifier, ProductState>((
  ref,
) {
  return ProductNotifier(ref.read(productRepoProvider));
});

class ProductNotifier extends StateNotifier<ProductState> {
  final ProductRepo productRepo;

  ProductNotifier(this.productRepo) : super(LoadingState());

  // laod product

  Future<void> getProducts() async {
    state = LoadingState();
    try {
      final product = await productRepo.getProducts();
      state = LoadedState(product);
    } catch (e) {
      state = ErrorState(e.toString());
    }
  }

  // search product
  Future<void> searchProducts(String query) async {
    state = LoadingState();
    try {
      final product = await productRepo.searchProducts(query);
      state = LoadedState(product);
    } catch (e) {
      state = ErrorState(e.toString());
    }
  }
}

sealed class ProductState {
  const ProductState();
}

class LoadingState extends ProductState {
  const LoadingState();
}

class LoadedState extends ProductState {
  final List<ProductModel> products;
  const LoadedState(this.products);
}

class ErrorState extends ProductState {
  final String? message;
  const ErrorState(this.message);
}
