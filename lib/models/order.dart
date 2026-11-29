// lib/models/order.dart
// Represents a placed order with all details including delivery info.

import 'order_item.dart';

class Order {
  final String orderId;
  final List<OrderItem> items;
  final double subtotal;
  final double deliveryCharge;
  final double totalAmount;
  final String paymentMethod;
  final String status;
  final DateTime orderDate;

  // Delivery information
  final String customerName;
  final String phone;
  final String deliveryAddress;

  const Order({
    required this.orderId,
    required this.items,
    required this.subtotal,
    required this.deliveryCharge,
    required this.totalAmount,
    required this.paymentMethod,
    required this.status,
    required this.orderDate,
    this.customerName = '',
    this.phone = '',
    this.deliveryAddress = '',
  });

  /// Total number of items across all order lines.
  int get totalItems =>
      items.fold(0, (sum, item) => sum + item.quantity);

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['orderId'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
      deliveryCharge: (json['deliveryCharge'] as num).toDouble(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      paymentMethod: json['paymentMethod'] as String,
      status: json['status'] as String,
      orderDate: DateTime.parse(json['orderDate'] as String),
      customerName: (json['customerName'] as String?) ?? '',
      phone: (json['phone'] as String?) ?? '',
      deliveryAddress: (json['deliveryAddress'] as String?) ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'items': items.map((e) => e.toJson()).toList(),
      'subtotal': subtotal,
      'deliveryCharge': deliveryCharge,
      'totalAmount': totalAmount,
      'paymentMethod': paymentMethod,
      'status': status,
      'orderDate': orderDate.toIso8601String(),
      'customerName': customerName,
      'phone': phone,
      'deliveryAddress': deliveryAddress,
    };
  }

  /// Returns a copy of this Order with updated fields.
  Order copyWith({
    String? status,
    String? customerName,
    String? phone,
    String? deliveryAddress,
  }) {
    return Order(
      orderId: orderId,
      items: items,
      subtotal: subtotal,
      deliveryCharge: deliveryCharge,
      totalAmount: totalAmount,
      paymentMethod: paymentMethod,
      status: status ?? this.status,
      orderDate: orderDate,
      customerName: customerName ?? this.customerName,
      phone: phone ?? this.phone,
      deliveryAddress: deliveryAddress ?? this.deliveryAddress,
    );
  }
}
