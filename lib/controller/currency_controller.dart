// providers/currency_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:strore_app/providers/providers_objects.dart';
import 'package:strore_app/service/product_service.dart';

final currencyProvider = StateNotifierProvider<CurrencyNotifier, CurrencyState>(
  (ref) {
    return CurrencyNotifier(ref.read(currencyServiceProvider));
  },
);

class CurrencyNotifier extends StateNotifier<CurrencyState> {
  final ProductService currencyService;

  CurrencyNotifier(this.currencyService) : super(CurrencyState());

  // for Load Exchange Rate

  Future<void> loadExchangeRates() async {
    try {
      final rates = await currencyService.getExchangeRates();
      state = state.copyWith(
        exchangeRates: rates['rates'],
        availableCurrencies: rates['availableCurrencies'],
        selectedCurrency: 'USD',
      );
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  void changeCurrency(String currency) {
    state = state.copyWith(selectedCurrency: currency);
  }
}

// class for Manage state of Currency Rate

class CurrencyState {
  final String selectedCurrency;
  final Map<String, dynamic>? exchangeRates;
  final List<String>? availableCurrencies;
  final String? error;

  CurrencyState({
    this.selectedCurrency = 'USD',
    this.exchangeRates,
    this.error,
    this.availableCurrencies,
  });

  CurrencyState copyWith({
    String? selectedCurrency,
    Map<String, dynamic>? exchangeRates,
    List<String>? availableCurrencies,
    String? error,
  }) {
    return CurrencyState(
      selectedCurrency: selectedCurrency ?? this.selectedCurrency,
      exchangeRates: exchangeRates ?? this.exchangeRates,
      error: error ?? this.error,
      availableCurrencies: availableCurrencies ?? this.availableCurrencies,
    );
  }

  double convertPrice(double usdPrice) {
    if (exchangeRates == null || selectedCurrency == 'USD') {
      return usdPrice;
    }
    final rate = exchangeRates![selectedCurrency] ?? 1.0;
    return usdPrice * rate;
  }
}
