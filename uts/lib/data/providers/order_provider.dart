import 'package:flutter/material.dart';

class OrderProvider with ChangeNotifier {
  final List<Map<String, dynamic>> _orders = [];
  int _unreadOrderCount = 0;

  List<Map<String, dynamic>> get orders => _orders;
  int get unreadOrderCount => _unreadOrderCount;

  void addOrder({
    required String orderId,
    required String user,
    required String address,
    required String paymentMethod,
    required double total,
    required List<Map<String, dynamic>> items,
  }) {
    _orders.insert(0, {
      "orderId": orderId,
      "user": user,
      "address": address,
      "paymentMethod": paymentMethod,
      "total": total,
      "items": List<Map<String, dynamic>>.from(items),
      "status": "Pending",
      "time": DateTime.now(),
      "isRead": false,
    });
    _unreadOrderCount++;
    notifyListeners();
  }

  void markOrderAsRead(String orderId) {
    final index = _orders.indexWhere((order) => order["orderId"] == orderId);
    if (index >= 0 && !_orders[index]["isRead"]) {
      _orders[index]["isRead"] = true;
      _unreadOrderCount--;
      notifyListeners();
    }
  }

  void markAllAsRead() {
    for (var order in _orders) {
      order["isRead"] = true;
    }
    _unreadOrderCount = 0;
    notifyListeners();
  }

  void updateOrderStatus(String orderId, String newStatus) {
    final index = _orders.indexWhere((order) => order["orderId"] == orderId);
    if (index >= 0) {
      _orders[index]["status"] = newStatus;
      notifyListeners();
    }
  }

  List<Map<String, dynamic>> getUnreadOrders() {
    return _orders.where((order) => !order["isRead"]).toList();
  }
}
