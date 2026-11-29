// lib/screens/order_success_screen.dart
// Shown after a successful order placement.

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/order.dart';
import '../utils/app_colors.dart';
import '../widgets/custom_button.dart';

class OrderSuccessScreen extends StatefulWidget {
  final Order order;

  /// Callback to switch the root bottom-nav tab.
  /// 0 = Home, 1 = Categories, 2 = Cart, 3 = My Orders, 4 = Profile.
  final void Function(int tabIndex)? onNavigateToTab;

  const OrderSuccessScreen({
    super.key,
    required this.order,
    this.onNavigateToTab,
  });

  @override
  State<OrderSuccessScreen> createState() => _OrderSuccessScreenState();
}

class _OrderSuccessScreenState extends State<OrderSuccessScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _scaleAnim =
        CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _fadeAnim =
        CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToTab(int index) {
    // Pop back to root (MainNavigationScreen)
    Navigator.of(context).popUntil((route) => route.isFirst);
    // Then switch the tab via callback
    widget.onNavigateToTab?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final dateFormatted =
        DateFormat('dd MMM yyyy, hh:mm a').format(order.orderDate);

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: FadeTransition(
              opacity: _fadeAnim,
              child: Column(
                children: [
                  const SizedBox(height: 20),

                  // Success icon
                  ScaleTransition(
                    scale: _scaleAnim,
                    child: Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF4CAF50), Color(0xFF8BC34A)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.success.withOpacity(0.35),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        color: Colors.white,
                        size: 56,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    'Order Placed Successfully!',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Thank you for shopping with ShopEase.\nYour order is confirmed!',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),

                  // Order details card
                  _InfoCard(children: [
                    // Order ID
                    Row(children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.receipt_long_rounded,
                            color: AppColors.primary, size: 20),
                      ),
                      const SizedBox(width: 10),
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        const Text('Order ID',
                            style: TextStyle(
                                fontSize: 11, color: AppColors.textHint)),
                        Text(order.orderId,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                              letterSpacing: 1,
                            )),
                      ]),
                    ]),
                    const SizedBox(height: 14),
                    _InfoRow(icon: Icons.calendar_today_rounded, label: 'Date', value: dateFormatted),
                    const SizedBox(height: 8),
                    _InfoRow(icon: Icons.payment_rounded, label: 'Payment', value: order.paymentMethod),
                    const SizedBox(height: 8),
                    _InfoRow(
                        icon: Icons.local_shipping_rounded,
                        label: 'Status',
                        value: order.status,
                        valueColor: AppColors.info),
                    // Show delivery address if available
                    if (order.customerName.isNotEmpty) ...[
                      const Divider(height: 20),
                      _InfoRow(
                          icon: Icons.person_rounded,
                          label: 'Name',
                          value: order.customerName),
                      const SizedBox(height: 8),
                      _InfoRow(
                          icon: Icons.phone_rounded,
                          label: 'Phone',
                          value: order.phone),
                      const SizedBox(height: 8),
                      _InfoRow(
                          icon: Icons.location_on_rounded,
                          label: 'Address',
                          value: order.deliveryAddress),
                    ],
                    const Divider(height: 24),

                    // Items
                    const Text('Ordered Items',
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary)),
                    const SizedBox(height: 10),
                    ...order.items.map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: CachedNetworkImage(
                                imageUrl: item.productImageUrl,
                                width: 48,
                                height: 48,
                                fit: BoxFit.cover,
                                errorWidget: (_, __, ___) => Container(
                                    width: 48,
                                    height: 48,
                                    color: AppColors.shimmerBase),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                                child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                  Text(item.productName,
                                      style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textPrimary),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis),
                                  Text(
                                      'Qty: ${item.quantity} × ₹${item.productPrice.toStringAsFixed(0)}',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.textSecondary)),
                                ])),
                            Text('₹${item.lineTotal.toStringAsFixed(0)}',
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.textPrimary)),
                          ]),
                        )),
                    const Divider(height: 16),
                    Row(children: [
                      const Text('Total Paid',
                          style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary)),
                      const Spacer(),
                      Text('₹${order.totalAmount.toStringAsFixed(0)}',
                          style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w900,
                              color: AppColors.primary)),
                    ]),
                  ]),
                  const SizedBox(height: 28),

                  // ── View My Orders ──
                  CustomButton(
                    label: 'View My Orders',
                    icon: Icons.receipt_long_outlined,
                    onPressed: () => _goToTab(3), // My Orders tab
                  ),
                  const SizedBox(height: 12),

                  // ── Continue Shopping → Home ──
                  CustomButton(
                    label: 'Continue Shopping',
                    icon: Icons.shopping_bag_outlined,
                    variant: ButtonVariant.outlined,
                    onPressed: () => _goToTab(0), // Home tab
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final List<Widget> children;
  const _InfoCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
              color: AppColors.shadow,
              blurRadius: 10,
              offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, children: children),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Icon(icon, size: 15, color: AppColors.textHint),
      const SizedBox(width: 6),
      Text('$label: ',
          style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
      Expanded(
          child: Text(value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: valueColor ?? AppColors.textPrimary,
              ),
              overflow: TextOverflow.ellipsis)),
    ]);
  }
}
