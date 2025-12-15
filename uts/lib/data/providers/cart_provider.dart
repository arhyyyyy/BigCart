import 'package:flutter/material.dart';

class CartProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _cartItems = [];
  final List<Map<String, dynamic>> _checkoutHistory = [];

  List<Map<String, dynamic>> get cartItems => _cartItems;
  List<Map<String, dynamic>> get checkoutHistory => _checkoutHistory;

  void addToCart(String name, String price, int quantity, String image) {
    final index = _cartItems.indexWhere((item) => item["name"] == name);
    if (index >= 0) {
      _cartItems[index]["quantity"] += quantity;
    } else {
      _cartItems.add({
        "name": name,
        "price": double.tryParse(price.replaceAll(RegExp(r'[^\d.]'), '')) ?? 0,
        "quantity": quantity,
        "image": image,
      });
    }
    notifyListeners();
  }

  void removeFromCart(String name) {
    _cartItems.removeWhere((item) => item["name"] == name);
    notifyListeners();
  }

  void incrementQuantity(String name) {
    final index = _cartItems.indexWhere((item) => item["name"] == name);
    if (index >= 0) {
      _cartItems[index]["quantity"]++;
      notifyListeners();
    }
  }

  void decrementQuantity(String name) {
    final index = _cartItems.indexWhere((item) => item["name"] == name);
    if (index >= 0) {
      if (_cartItems[index]["quantity"] > 1) {
        _cartItems[index]["quantity"]--;
      } else {
        _cartItems.removeAt(index);
      }
      notifyListeners();
    }
  }

  double getTotalPrice() {
    double total = 0;
    for (var item in _cartItems) {
      total += (item["price"] as double) * (item["quantity"] as int);
    }
    return total;
  }

  void checkout(String userName, String address, String paymentMethod) {
    if (_cartItems.isEmpty) return;

    final checkoutData = {
      "orderId": "ORD",
      "user": userName,
      "address": address,
      "paymentMethod": paymentMethod,
      "items": List<Map<String, dynamic>>.from(_cartItems),
      "total": getTotalPrice(),
      "status": "Pending",
      "time": DateTime.now(),
    };

    _checkoutHistory.add(checkoutData);
    _cartItems.clear();
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}
