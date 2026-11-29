// lib/services/storage_service.dart
// Handles all local persistence using SharedPreferences.
// Cart items and orders are stored as JSON strings.

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../utils/app_constants.dart';

class StorageService {
  static SharedPreferences? _prefs;

  /// Must be called once at app startup before anything else uses storage.
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get _instance {
    if (_prefs == null) {
      throw StateError(
        'StorageService not initialised. Call StorageService.init() first.',
      );
    }
    return _prefs!;
  }

  // ─── CART ─────────────────────────────────────────────────────────────────

  /// Saves the cart items list to local storage.
  static Future<bool> saveCart(List<CartItem> items) async {
    try {
      final jsonList = items.map((e) => e.toJson()).toList();
      final jsonStr = jsonEncode(jsonList);
      return await _instance.setString(AppConstants.cartKey, jsonStr);
    } catch (e) {
      // Log but don't crash — cart will just not persist this save.
      return false;
    }
  }

  /// Loads cart items from local storage. Returns empty list on any error.
  static List<CartItem> loadCart() {
    try {
      final jsonStr = _instance.getString(AppConstants.cartKey);
      if (jsonStr == null || jsonStr.isEmpty) return [];
      final jsonList = jsonDecode(jsonStr) as List<dynamic>;
      return jsonList
          .map((e) => CartItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }

  /// Clears cart from local storage.
  static Future<bool> clearCart() async {
    return await _instance.remove(AppConstants.cartKey);
  }

  // ─── ORDERS ───────────────────────────────────────────────────────────────

  /// Saves the full orders list to local storage.
  static Future<bool> saveOrders(List<Order> orders) async {
    try {
      final jsonList = orders.map((e) => e.toJson()).toList();
      final jsonStr = jsonEncode(jsonList);
      return await _instance.setString(AppConstants.ordersKey, jsonStr);
    } catch (e) {
      return false;
    }
  }

  /// Loads orders from local storage. Returns empty list on any error.
  static List<Order> loadOrders() {
    try {
      final jsonStr = _instance.getString(AppConstants.ordersKey);
      if (jsonStr == null || jsonStr.isEmpty) return [];
      final jsonList = jsonDecode(jsonStr) as List<dynamic>;
      return jsonList
          .map((e) => Order.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      return [];
    }
  }
}
