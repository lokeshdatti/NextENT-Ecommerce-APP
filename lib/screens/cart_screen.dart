// lib/screens/cart_screen.dart
// Shopping cart screen with item list, price summary, and checkout button.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_constants.dart';
import '../widgets/cart_item_card.dart';
import '../widgets/custom_button.dart';
import '../widgets/empty_state.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  final void Function(int tabIndex)? onNavigateToTab;

  const CartScreen({super.key, this.onNavigateToTab});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Consumer<CartProvider>(
          builder: (_, cart, __) => Text(
            'Shopping Cart (${cart.totalQuantity})',
          ),
        ),
        // Hide back button when used as a bottom nav tab.
        automaticallyImplyLeading: Navigator.of(context).canPop(),
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, _) {
          if (cart.isEmpty) {
            return EmptyState(
              icon: Icons.shopping_cart_outlined,
              title: 'Your cart is empty',
              subtitle:
                  'Add products to your cart and they will appear here.',
              buttonLabel: 'Start Shopping',
              onButtonPressed: () {
                // Switch to Home tab; fall back to pop if pushed as a route
                if (onNavigateToTab != null) {
                  onNavigateToTab!(0);
                } else if (Navigator.of(context).canPop()) {
                  Navigator.of(context).pop();
                }
              },
            );
          }

          return Column(
            children: [
              // Cart items list
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                  itemCount: cart.items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (_, i) =>
                      CartItemCard(cartItem: cart.items[i]),
                ),
              ),

              // Order Summary section
              _OrderSummaryPanel(cart: cart, onNavigateToTab: onNavigateToTab),
            ],
          );
        },
      ),
    );
  }
}

class _OrderSummaryPanel extends StatelessWidget {
  final CartProvider cart;
  final void Function(int tabIndex)? onNavigateToTab;

  const _OrderSummaryPanel({required this.cart, this.onNavigateToTab});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.of(context).padding.bottom,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order Summary',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 14),

          _SummaryRow(label: 'Subtotal', value: '₹${cart.subtotal.toStringAsFixed(0)}'),
          const SizedBox(height: 6),
          _SummaryRow(
            label: 'Delivery Charges',
            value: cart.deliveryCharge == 0
                ? 'FREE'
                : '₹${cart.deliveryCharge.toStringAsFixed(0)}',
            valueColor:
                cart.deliveryCharge == 0 ? AppColors.success : null,
          ),
          if (cart.subtotal < AppConstants.freeDeliveryThreshold) ...[
            const SizedBox(height: 4),
            Text(
              'Add ₹${(AppConstants.freeDeliveryThreshold - cart.subtotal).toStringAsFixed(0)} more for free delivery!',
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.textHint,
              ),
            ),
          ],
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 10),
            child: Divider(),
          ),
          _SummaryRow(
            label: 'Total Payable',
            value: '₹${cart.grandTotal.toStringAsFixed(0)}',
            isBold: true,
            valueFontSize: 20,
          ),
          const SizedBox(height: 16),
          CustomButton(
            label: 'Proceed to Checkout',
            icon: Icons.arrow_forward_rounded,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CheckoutScreen(onNavigateToTab: onNavigateToTab),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  final double? valueFontSize;
  final Color? valueColor;

  const _SummaryRow({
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
            fontWeight: isBold ? FontWeight.w700 : FontWeight.w400,
            color: isBold ? AppColors.textPrimary : AppColors.textSecondary,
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
