import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;

import 'package:strore_app/models/product_model.dart';

class ProductService {
  static const String apiUrl = 'https://fakestoreapi.com/products';
  static const String exchangeUrl =
      'https://api.exchangerate-api.com/v4/latest/USD';

  // get prodcut

  Future<List<ProductModel>> getproduct() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);

      List<ProductModel> productList =
          data.map((e) => ProductModel.fromJson(e)).toList();
      return productList;
    } else {
      throw Exception("Failed to Load products");
    }
  }

  // exchange currency
  Future<Map<String, dynamic>> getExchangeRates() async {
    log("calling exchange api");
    final response = await http.get(Uri.parse(exchangeUrl));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final Map<String, dynamic> rates = data['rates'];
      final List<String> availableCurrencies = rates.keys.toList();
      log("${rates.keys}");

      return {'rates': rates, 'availableCurrencies': availableCurrencies};
    } else {
      throw Exception('Failed to load exchange rates');
    }
  }
}
