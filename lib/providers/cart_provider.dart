import 'package:flutter/material.dart';
import '../models/plant.dart';

class CartProvider with ChangeNotifier {
  final List<Plant> _items = [];

  List<Plant> get items => _items;

  int get itemCount => _items.length;

  double get totalPrice {
    return _items.fold(0.0, (sum, item) => sum + item.price);
  }

  void addToCart(Plant plant) {
    _items.add(plant);
    notifyListeners();
  }

  void removeFromCart(Plant plant) {
    _items.remove(plant);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
