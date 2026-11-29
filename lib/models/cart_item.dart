// lib/models/cart_item.dart
// Represents a single item in the shopping cart.

import 'product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product,
    required this.quantity,
  }) : assert(quantity > 0, 'Quantity must be at least 1');

  /// Total price for this cart item line (price × quantity).
  double get totalPrice => product.price * quantity;

  /// Creates a CartItem from a JSON map.
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: Product.fromJson(json['product'] as Map<String, dynamic>),
      quantity: json['quantity'] as int,
    );
  }

  /// Converts this CartItem to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
    };
  }

  /// Returns a copy with updated quantity.
  CartItem copyWith({int? quantity}) {
    return CartItem(
      product: product,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CartItem && other.product.id == product.id);

  @override
  int get hashCode => product.id.hashCode;
}
