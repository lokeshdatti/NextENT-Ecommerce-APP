// lib/providers/order_provider.dart
// Manages order history state using the Provider pattern.
// Orders are persisted to local storage immediately after placement.

import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/order_item.dart';
import '../services/storage_service.dart';
import '../utils/app_constants.dart';

class OrderProvider extends ChangeNotifier {
  final List<Order> _orders = [];
  final Uuid _uuid = const Uuid();

  /// Whether orders have been loaded from storage.
  bool _isLoaded = false;

  OrderProvider() {
    _loadFromStorage();
  }

  // ─── Getters ──────────────────────────────────────────────────────────────

  /// All orders, most recent first.
  List<Order> get orders => List.unmodifiable(_orders);

  bool get hasOrders => _orders.isNotEmpty;

  bool get isLoaded => _isLoaded;

  // ─── Order Placement ──────────────────────────────────────────────────────

  /// Places a new order from the current cart items.
  ///
  /// Returns the placed [Order] so callers can display the success screen.
  /// Throws [ArgumentError] if cart is empty.
  Order placeOrder({
    required List<CartItem> cartItems,
    required double subtotal,
    required double deliveryCharge,
    required String paymentMethod,
    required String customerName,
    required String phone,
    required String deliveryAddress,
  }) {
    if (cartItems.isEmpty) {
      throw ArgumentError('Cannot place order with empty cart.');
    }
    if (paymentMethod.isEmpty) {
      throw ArgumentError('A payment method must be selected.');
    }

    final orderId = 'SE-${_uuid.v4().substring(0, 8).toUpperCase()}';

    final orderItems = cartItems.map((cartItem) {
      return OrderItem(
        productId: cartItem.product.id,
        productName: cartItem.product.name,
        productImageUrl: cartItem.product.imageUrl,
        productPrice: cartItem.product.price,
        quantity: cartItem.quantity,
      );
    }).toList();

    final newOrder = Order(
      orderId: orderId,
      items: orderItems,
      subtotal: subtotal,
      deliveryCharge: deliveryCharge,
      totalAmount: subtotal + deliveryCharge,
      paymentMethod: paymentMethod,
      status: AppConstants.orderStatusPlaced,
      orderDate: DateTime.now(),
      customerName: customerName,
      phone: phone,
      deliveryAddress: deliveryAddress,
    );

    // Insert at beginning so newest order shows first.
    _orders.insert(0, newOrder);
    _persist();
    notifyListeners();
    return newOrder;
  }

  // ─── Persistence ──────────────────────────────────────────────────────────

  void _loadFromStorage() {
    final saved = StorageService.loadOrders();
    _orders.addAll(saved);
    _isLoaded = true;
    notifyListeners();
  }

  void _persist() {
    StorageService.saveOrders(_orders);
  }
}
