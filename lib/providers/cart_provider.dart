// lib/providers/cart_provider.dart
// Manages shopping cart state using the Provider pattern.
// All cart mutations are automatically persisted to local storage.

import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/storage_service.dart';
import '../utils/app_constants.dart';

class CartProvider extends ChangeNotifier {
  /// Internal map: productId → CartItem for O(1) lookups.
  final Map<String, CartItem> _items = {};

  /// Whether the cart has been loaded from storage yet.
  bool _isLoaded = false;

  CartProvider() {
    _loadFromStorage();
  }

  // ─── Getters ──────────────────────────────────────────────────────────────

  /// All cart items as an unmodifiable list.
  List<CartItem> get items => List.unmodifiable(_items.values.toList());

  /// Total number of distinct products in the cart.
  int get itemCount => _items.length;

  /// Total number of units in the cart (e.g. 2× phone + 3× case = 5).
  int get totalQuantity =>
      _items.values.fold(0, (sum, item) => sum + item.quantity);

  /// Sum of all item line totals (before delivery).
  double get subtotal =>
      _items.values.fold(0.0, (sum, item) => sum + item.totalPrice);

  /// Delivery charge: free above threshold, otherwise fixed charge.
  double get deliveryCharge =>
      subtotal >= AppConstants.freeDeliveryThreshold
          ? 0.0
          : AppConstants.deliveryCharge;

  /// Grand total payable.
  double get grandTotal => subtotal + deliveryCharge;

  bool get isEmpty => _items.isEmpty;

  bool get isLoaded => _isLoaded;

  // ─── Mutations ────────────────────────────────────────────────────────────

  /// Adds a product to the cart. If already present, increases quantity.
  /// Returns true if this was a fresh addition (useful for showing messages).
  bool addProduct(Product product, {int quantity = 1}) {
    assert(quantity > 0, 'Quantity must be positive');
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity += quantity;
    } else {
      _items[product.id] = CartItem(product: product, quantity: quantity);
    }
    _persist();
    notifyListeners();
    return !_items.containsKey(product.id);
  }

  /// Increases quantity of an existing cart item by 1.
  void increaseQuantity(String productId) {
    if (_items.containsKey(productId)) {
      _items[productId]!.quantity++;
      _persist();
      notifyListeners();
    }
  }

  /// Decreases quantity by 1. Removes the item if quantity would reach 0.
  void decreaseQuantity(String productId) {
    if (!_items.containsKey(productId)) return;
    if (_items[productId]!.quantity <= 1) {
      _items.remove(productId);
    } else {
      _items[productId]!.quantity--;
    }
    _persist();
    notifyListeners();
  }

  /// Removes a product entirely from the cart.
  void removeProduct(String productId) {
    _items.remove(productId);
    _persist();
    notifyListeners();
  }

  /// Returns true if the product (by id) is in the cart.
  bool contains(String productId) => _items.containsKey(productId);

  /// Returns the quantity of a specific product (0 if not in cart).
  int quantityOf(String productId) => _items[productId]?.quantity ?? 0;

  /// Clears all items from the cart (called after order placement).
  Future<void> clearCart() async {
    _items.clear();
    await StorageService.clearCart();
    notifyListeners();
  }

  // ─── Persistence ──────────────────────────────────────────────────────────

  void _loadFromStorage() {
    final saved = StorageService.loadCart();
    for (final item in saved) {
      _items[item.product.id] = item;
    }
    _isLoaded = true;
    notifyListeners();
  }

  void _persist() {
    StorageService.saveCart(_items.values.toList());
  }
}
