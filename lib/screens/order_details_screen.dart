// lib/screens/order_details_screen.dart
// Detailed view of a single placed order.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/order.dart';
import '../utils/app_colors.dart';
import '../utils/app_constants.dart';

class OrderDetailsScreen extends StatelessWidget {
  final Order order;

  const OrderDetailsScreen({super.key, required this.order});

  Color _statusColor(String status) {
    switch (status) {
      case AppConstants.orderStatusDelivered:
        return AppColors.success;
      case AppConstants.orderStatusProcessing:
      case AppConstants.orderStatusShipped:
        return AppColors.warning;
      default:
        return AppColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dateFormatted =
        DateFormat('dd MMM yyyy, hh:mm a').format(order.orderDate);
    final statusColor = _statusColor(order.status);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          order.orderId,
          style: const TextStyle(fontSize: 15, letterSpacing: 0.5),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status banner
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border:
                    Border.all(color: statusColor.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(
                    _statusIcon(order.status),
                    color: statusColor,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.status,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: statusColor,
                        ),
                      ),
                      Text(
                        'Your order is ${order.status.toLowerCase()}',
                        style: TextStyle(
                          fontSize: 13,
                          color: statusColor.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Order info card
            _InfoCard(
              children: [
                _DetailRow(
                  icon: Icons.confirmation_number_rounded,
                  label: 'Order ID',
                  value: order.orderId,
                  valueStyle: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                    letterSpacing: 0.5,
                  ),
                ),
                const Divider(height: 20),
                _DetailRow(
                  icon: Icons.calendar_today_rounded,
                  label: 'Order Date',
                  value: dateFormatted,
                ),
                const SizedBox(height: 10),
                _DetailRow(
                  icon: Icons.payment_rounded,
                  label: 'Payment',
                  value: order.paymentMethod,
                ),
                const SizedBox(height: 10),
                _DetailRow(
                  icon: Icons.inventory_2_rounded,
                  label: 'Items',
                  value:
                      '${order.items.length} product${order.items.length > 1 ? 's' : ''}, ${order.totalItems} unit${order.totalItems > 1 ? 's' : ''}',
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Delivery information card
            if (order.customerName.isNotEmpty) ...[
              _InfoCard(
                title: 'Delivery Information',
                children: [
                  _DetailRow(
                    icon: Icons.person_rounded,
                    label: 'Name',
                    value: order.customerName,
                  ),
                  const SizedBox(height: 10),
                  _DetailRow(
                    icon: Icons.phone_rounded,
                    label: 'Phone',
                    value: order.phone,
                  ),
                  const SizedBox(height: 10),
                  _DetailRow(
                    icon: Icons.location_on_rounded,
                    label: 'Address',
                    value: order.deliveryAddress,
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],

            // Order items
            _InfoCard(
              title: 'Order Items',
              children: order.items
                  .map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: CachedNetworkImage(
                              imageUrl: item.productImageUrl,
                              width: 56,
                              height: 56,
                              fit: BoxFit.cover,
                              errorWidget: (_, __, ___) => Container(
                                width: 56,
                                height: 56,
                                color: AppColors.shimmerBase,
                                child: const Icon(
                                  Icons.image_not_supported_outlined,
                                  size: 24,
                                  color: AppColors.textHint,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.productName,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.textPrimary,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Qty: ${item.quantity}  ×  ₹${item.productPrice.toStringAsFixed(0)} each',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '₹${item.lineTotal.toStringAsFixed(0)}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),

            // Price breakdown
            _InfoCard(
              title: 'Price Breakdown',
              children: [
                _PriceRow(label: 'Subtotal', value: '₹${order.subtotal.toStringAsFixed(0)}'),
                const SizedBox(height: 8),
                _PriceRow(
                  label: 'Delivery Charges',
                  value: order.deliveryCharge == 0
                      ? 'FREE'
                      : '₹${order.deliveryCharge.toStringAsFixed(0)}',
                  valueColor: order.deliveryCharge == 0
                      ? AppColors.success
                      : null,
                ),
                const Divider(height: 20),
                _PriceRow(
                  label: 'Total Paid',
                  value: '₹${order.totalAmount.toStringAsFixed(0)}',
                  isBold: true,
                  valueFontSize: 20,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Cancel order button (only if not yet delivered)
            if (order.status != AppConstants.orderStatusDelivered)
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('Cancel Order?'),
                        content: Text(
                            'Are you sure you want to cancel order ${order.orderId}?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: const Text('No, Keep It'),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(ctx);
                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      'Order cancellation requested. Refund in 3-5 days.'),
                                  backgroundColor: Colors.orange,
                                ),
                              );
                            },
                            child: const Text('Yes, Cancel',
                                style:
                                    TextStyle(color: AppColors.error)),
                          ),
                        ],
                      ),
                    );
                  },
                  icon: const Icon(Icons.cancel_outlined,
                      color: AppColors.error),
                  label: const Text('Cancel Order',
                      style: TextStyle(
                          color: AppColors.error,
                          fontWeight: FontWeight.w600)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.error),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  IconData _statusIcon(String status) {
    switch (status) {
      case AppConstants.orderStatusDelivered:
        return Icons.check_circle_rounded;
      case AppConstants.orderStatusProcessing:
        return Icons.autorenew_rounded;
      case AppConstants.orderStatusShipped:
        return Icons.local_shipping_rounded;
      default:
        return Icons.receipt_long_rounded;
    }
  }
}

// ─── Helper widgets ────────────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  final String? title;
  final List<Widget> children;

  const _InfoCard({this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(
              title!,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 14),
          ],
          ...children,
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final TextStyle? valueStyle;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 15, color: AppColors.textHint),
        const SizedBox(width: 8),
        Text(
          '$label:  ',
          style: const TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: valueStyle ??
                const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
          ),
        ),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final double? valueFontSize;
  final Color? valueColor;

  const _PriceRow({
    required this.label,
    required this.value,
    this.isBold = false,
    this.valueFontSize,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isBold ? AppColors.textPrimary : AppColors.textSecondary,
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: valueFontSize ?? 14,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
            color: valueColor ?? (isBold ? AppColors.primary : AppColors.textPrimary),
          ),
        ),
      ],
    );
  }
}
