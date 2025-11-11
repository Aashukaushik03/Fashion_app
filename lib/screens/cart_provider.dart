import 'package:flutter/material.dart';

class CartProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _cartItems = [];

  List<Map<String, dynamic>> get cartItems => _cartItems;

  void addToCart(Map<String, dynamic> product) {
    // Check if product already in cart
    final index = _cartItems.indexWhere((item) => item['name'] == product['name']);
    if (index != -1) {
      _cartItems[index]['quantity'] += 1;
    } else {
      _cartItems.add({
        'name': product['name'],
        'price': product['price'],
        'img': product['img'],
        'quantity': 1,
      });
    }
    notifyListeners();
  }

  void removeFromCart(String name) {
    _cartItems.removeWhere((item) => item['name'] == name);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  double get totalPrice {
    double total = 0.0;
    for (var item in _cartItems) {
      total += double.parse(item['price'].toString().replaceAll('₹', '')) * item['quantity'];
    }
    return total;
  }

  void addItem(param0, item, param2) {}
}
