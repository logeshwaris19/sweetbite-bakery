import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'products.dart';

class CartLine {
  const CartLine({required this.product, required this.quantity});

  final BakeryProduct product;
  final int quantity;

  int get total => product.price * quantity;
}

class BakeryStore extends ChangeNotifier {
  BakeryStore._(this._preferences, this._isDarkMode, this._cart);

  final SharedPreferences _preferences;
  bool _isDarkMode;
  final Map<String, int> _cart;

  bool get isDarkMode => _isDarkMode;

  List<CartLine> get cart => _cart.entries
      .map((entry) {
        final product = products.firstWhere((item) => item.name == entry.key);
        return CartLine(product: product, quantity: entry.value);
      })
      .toList(growable: false);

  int get cartCount => _cart.values.fold(0, (total, count) => total + count);

  static Future<BakeryStore> create() async {
    final preferences = await SharedPreferences.getInstance();
    final cart = <String, int>{};
    final encodedCart = preferences.getString('sweetbiteFlutterCart');

    if (encodedCart != null) {
      try {
        final decoded = jsonDecode(encodedCart);
        if (decoded is Map<String, dynamic>) {
          for (final entry in decoded.entries) {
            final knownProduct = products.any(
              (product) => product.name == entry.key,
            );
            final quantity = entry.value;
            if (knownProduct && quantity is int && quantity > 0) {
              cart[entry.key] = quantity;
            }
          }
        }
      } on FormatException catch (error) {
        debugPrint('Unable to read saved cart: $error');
      }
    }

    return BakeryStore._(
      preferences,
      preferences.getBool('sweetbiteFlutterDarkMode') ?? false,
      cart,
    );
  }

  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
    await _preferences.setBool('sweetbiteFlutterDarkMode', _isDarkMode);
  }

  Future<void> addToCart(BakeryProduct product) async {
    _cart.update(product.name, (quantity) => quantity + 1, ifAbsent: () => 1);
    notifyListeners();
    await _saveCart();
  }

  Future<void> changeQuantity(BakeryProduct product, int change) async {
    final quantity = (_cart[product.name] ?? 0) + change;
    if (quantity <= 0) {
      _cart.remove(product.name);
    } else {
      _cart[product.name] = quantity;
    }
    notifyListeners();
    await _saveCart();
  }

  Future<void> removeFromCart(BakeryProduct product) async {
    _cart.remove(product.name);
    notifyListeners();
    await _saveCart();
  }

  Future<void> _saveCart() async {
    await _preferences.setString('sweetbiteFlutterCart', jsonEncode(_cart));
  }
}
