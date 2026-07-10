import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class HealthcareCartItem {
  const HealthcareCartItem({
    required this.id,
    required this.name,
    required this.amount,
    required this.price,
    required this.artwork,
    required this.accentColorValue,
    this.oldPrice,
    this.quantity = 1,
  });

  final String id;
  final String name;
  final String amount;
  final String price;
  final String? oldPrice;
  final String artwork;
  final int accentColorValue;
  final int quantity;

  HealthcareCartItem copyWith({int? quantity}) {
    return HealthcareCartItem(
      id: id,
      name: name,
      amount: amount,
      price: price,
      oldPrice: oldPrice,
      artwork: artwork,
      accentColorValue: accentColorValue,
      quantity: quantity ?? this.quantity,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'amount': amount,
      'price': price,
      'oldPrice': oldPrice,
      'artwork': artwork,
      'accentColorValue': accentColorValue,
      'quantity': quantity,
    };
  }

  static HealthcareCartItem? fromJson(String source) {
    try {
      final data = jsonDecode(source);
      if (data is! Map<String, dynamic>) {
        return null;
      }

      return HealthcareCartItem(
        id: data['id'] as String,
        name: data['name'] as String,
        amount: data['amount'] as String,
        price: data['price'] as String,
        oldPrice: data['oldPrice'] as String?,
        artwork: data['artwork'] as String,
        accentColorValue: data['accentColorValue'] as int,
        quantity: data['quantity'] as int? ?? 1,
      );
    } catch (_) {
      return null;
    }
  }
}

class HealthcareActivityService {
  static const String _cartCountKey = 'healthcare_cart_count';
  static const String _cartItemsKey = 'healthcare_cart_items';
  static const String _appointmentsKey = 'healthcare_appointments';

  static Future<int> getCartCount() async {
    final prefs = await SharedPreferences.getInstance();
    final items = await getCartItems();
    if (items.isEmpty) {
      return prefs.getInt(_cartCountKey) ?? 0;
    }

    return items.fold<int>(0, (sum, item) => sum + item.quantity);
  }

  static Future<void> incrementCartCount() async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt(_cartCountKey) ?? 0;
    await prefs.setInt(_cartCountKey, current + 1);
  }

  static Future<List<HealthcareCartItem>> getCartItems() async {
    final prefs = await SharedPreferences.getInstance();
    final savedItems = prefs.getStringList(_cartItemsKey) ?? <String>[];
    return savedItems
        .map(HealthcareCartItem.fromJson)
        .whereType<HealthcareCartItem>()
        .toList();
  }

  static Future<void> addCartItem(HealthcareCartItem item) async {
    final items = await getCartItems();
    final existingIndex = items.indexWhere(
      (cartItem) => cartItem.id == item.id,
    );
    if (existingIndex == -1) {
      items.add(item);
    } else {
      final existing = items[existingIndex];
      items[existingIndex] = existing.copyWith(
        quantity: existing.quantity + item.quantity,
      );
    }

    await _saveCartItems(items);
  }

  static Future<void> updateCartQuantity(String id, int quantity) async {
    final items = await getCartItems();
    if (quantity < 1) {
      items.removeWhere((item) => item.id == id);
    } else {
      final index = items.indexWhere((item) => item.id == id);
      if (index != -1) {
        items[index] = items[index].copyWith(quantity: quantity);
      }
    }

    await _saveCartItems(items);
  }

  static Future<void> removeCartItem(String id) async {
    final items = await getCartItems();
    items.removeWhere((item) => item.id == id);
    await _saveCartItems(items);
  }

  static Future<void> clearCart() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_cartItemsKey);
    await prefs.setInt(_cartCountKey, 0);
  }

  static Future<void> _saveCartItems(List<HealthcareCartItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      _cartItemsKey,
      items.map((item) => jsonEncode(item.toJson())).toList(),
    );
    await prefs.setInt(
      _cartCountKey,
      items.fold<int>(0, (sum, item) => sum + item.quantity),
    );
  }

  static Future<List<String>> getAppointments() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_appointmentsKey) ?? <String>[];
  }

  static Future<void> addAppointment(String appointment) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getStringList(_appointmentsKey) ?? <String>[];
    current.insert(0, appointment);
    await prefs.setStringList(_appointmentsKey, current.take(5).toList());
  }
}
