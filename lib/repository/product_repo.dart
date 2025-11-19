import 'package:strore_app/models/product_model.dart';
import 'package:strore_app/service/product_service.dart';

class ProductRepo {
  final ProductService productService;
  ProductRepo({required this.productService});

  Future<List<ProductModel>> getProducts() async {
    return await productService.getproduct();
  }

  Future<List<ProductModel>> searchProducts(String query) async {
    final allProducts = await productService.getproduct();
    return allProducts.where((product) {
      return product.title!.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
}
