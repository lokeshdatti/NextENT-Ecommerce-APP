// lib/models/order_item.dart
// Represents a single product line in a placed order (snapshot at order time).

class OrderItem {
  final String productId;
  final String productName;
  final String productImageUrl;
  final double productPrice;
  final int quantity;

  const OrderItem({
    required this.productId,
    required this.productName,
    required this.productImageUrl,
    required this.productPrice,
    required this.quantity,
  });

  /// Total price for this line.
  double get lineTotal => productPrice * quantity;

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      productImageUrl: json['productImageUrl'] as String,
      productPrice: (json['productPrice'] as num).toDouble(),
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'productImageUrl': productImageUrl,
      'productPrice': productPrice,
      'quantity': quantity,
    };
  }
}
