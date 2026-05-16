import 'package:flutter/material.dart';
import 'services/points_service.dart';

class CartItem {
  final String name;
  final double price;
  int quantity;

  CartItem({required this.name, required this.price, this.quantity = 1});
}

class OrderHistory {
  final List<CartItem> items;
  final double total;
  final int pointsEarned;
  final DateTime date;

  OrderHistory({
    required this.items,
    required this.total,
    required this.pointsEarned,
    required this.date,
  });
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  final List<OrderHistory> _orders = [];
  int _totalPoints = 0;
  double _totalSpent = 0;
  bool _loaded = false;

  List<CartItem> get items => _items;
  List<OrderHistory> get orders => _orders;
  int get totalPoints => _totalPoints;
  double get totalSpent => _totalSpent;
  bool get loaded => _loaded;

  double get total =>
      _items.fold(0, (sum, item) => sum + item.price * item.quantity);

  int get totalItems =>
      _items.fold(0, (sum, item) => sum + item.quantity);

  int get pendingPoints => (total * 10).round();

  String get tier => PointsService.getTier(_totalPoints);
  String get tierAr => PointsService.getTierAr(_totalPoints);
  int get nextTierPoints => PointsService.nextTierPoints(_totalPoints);

  // تحميل البيانات من Firestore
  Future<void> loadFromFirestore() async {
    final data = await PointsService.loadUserData();
    _totalPoints = (data['points'] as num?)?.toInt() ?? 0;
    _totalSpent = (data['totalSpent'] as num?)?.toDouble() ?? 0.0;
    _loaded = true;
    notifyListeners();
  }

  void addItem(String name, double price) {
    final existing = _items.where((i) => i.name == name).toList();
    if (existing.isNotEmpty) {
      existing.first.quantity++;
    } else {
      _items.add(CartItem(name: name, price: price));
    }
    notifyListeners();
  }

  void removeItem(String name) {
    final existing = _items.where((i) => i.name == name).toList();
    if (existing.isNotEmpty) {
      if (existing.first.quantity > 1) {
        existing.first.quantity--;
      } else {
        _items.removeWhere((i) => i.name == name);
      }
    }
    notifyListeners();
  }

  void removeItemCompletely(String name) {
    _items.removeWhere((i) => i.name == name);
    notifyListeners();
  }

  Future<void> placeOrder() async {
    if (_items.isEmpty) return;

    final earned = pendingPoints;
    final orderTotal = total;

    // حفظ في Firestore
    await PointsService.addOrder(
      items: _items
          .map((i) => {
                'name': i.name,
                'price': i.price,
                'quantity': i.quantity,
              })
          .toList(),
      total: orderTotal,
      pointsEarned: earned,
    );

    _orders.insert(
      0,
      OrderHistory(
        items: List.from(_items),
        total: orderTotal,
        pointsEarned: earned,
        date: DateTime.now(),
      ),
    );

    _totalPoints += earned;
    _totalSpent += orderTotal;
    _items.clear();
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
