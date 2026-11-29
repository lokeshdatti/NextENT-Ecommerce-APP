import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_item.dart';
import '../providers/cart_provider.dart';
import '../providers/order_provider.dart';
import '../screens/profile_screen.dart';
import '../utils/app_colors.dart';
import '../utils/app_constants.dart';
import '../widgets/custom_button.dart';
import 'order_success_screen.dart';
import 'payment_screen.dart';

class CheckoutScreen extends StatefulWidget {
  /// Called when the user taps "Continue Shopping" on the success screen.
  /// Receives the tab index to switch to (0 = Home, 3 = My Orders).
  final void Function(int tabIndex)? onNavigateToTab;

  const CheckoutScreen({super.key, this.onNavigateToTab});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();

  // Delivery info controllers
  final _nameCtrl    = TextEditingController();
  final _phoneCtrl   = TextEditingController();
  final _addressCtrl = TextEditingController();

  String _selectedPayment = '';
  bool   _isPlacingOrder  = false;

  @override
  void initState() {
    super.initState();
    _prefillFromProfile();
  }

  Future<void> _prefillFromProfile() async {
    await ProfileData.load();
    if (!mounted) return;
    if (_nameCtrl.text.isEmpty && ProfileData.name.isNotEmpty) {
      _nameCtrl.text = ProfileData.name;
    }
    if (_phoneCtrl.text.isEmpty && ProfileData.phone.isNotEmpty) {
      _phoneCtrl.text = ProfileData.phone;
    }
    if (_addressCtrl.text.isEmpty && ProfileData.address.isNotEmpty) {
      _addressCtrl.text = ProfileData.address;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  Future<void> _handlePaymentAndOrder(BuildContext context) async {
    // Validate delivery form first
    if (!(_formKey.currentState?.validate() ?? false)) {
      _showError('Please fill in all delivery details.');
      return;
    }

    final cart = context.read<CartProvider>();
    final orderProvider = context.read<OrderProvider>();

    if (cart.isEmpty) {
      _showError('Your cart is empty. Add products before checkout.');
      return;
    }
    if (_selectedPayment.isEmpty) {
      _showError('Please select a payment method.');
      return;
    }

    // For UPI, navigate to UPI payment simulation screen first
    if (_selectedPayment == AppConstants.paymentUPI) {
      final confirmed = await Navigator.push<bool>(
        context,
        MaterialPageRoute(
          builder: (_) => PaymentScreen(amount: cart.grandTotal),
        ),
      );
      if (confirmed != true || !mounted) return;
    }

    setState(() => _isPlacingOrder = true);

    try {
      final cartItems = List<CartItem>.from(cart.items);
      final order = orderProvider.placeOrder(
        cartItems: cartItems,
        subtotal: cart.subtotal,
        deliveryCharge: cart.deliveryCharge,
        paymentMethod: _selectedPayment,
        customerName: _nameCtrl.text.trim(),
        phone: _phoneCtrl.text.trim(),
        deliveryAddress: _addressCtrl.text.trim(),
      );

      await cart.clearCart();

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => OrderSuccessScreen(
            order: order,
            onNavigateToTab: widget.onNavigateToTab,
          ),
        ),
        (route) => route.isFirst,
      );
    } catch (e) {
      _showError('Failed to place order. Please try again.');
    } finally {
      if (mounted) setState(() => _isPlacingOrder = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
          tooltip: 'Cancel',
        ),
      ),
      body: Consumer<CartProvider>(
        builder: (context, cart, _) {
          return Form(
            key: _formKey,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ── Delivery Information ──────────────────────────
                        _SectionCard(
                          title: 'Delivery Information',
                          icon: Icons.location_on_rounded,
                          child: Column(
                            children: [
                              _DeliveryField(
                                controller: _nameCtrl,
                                label: 'Full Name',
                                hint: 'e.g. Rahul Sharma',
                                icon: Icons.person_rounded,
                                keyboardType: TextInputType.name,
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                        ? 'Full name is required'
                                        : null,
                              ),
                              const SizedBox(height: 12),
                              _DeliveryField(
                                controller: _phoneCtrl,
                                label: 'Phone Number',
                                hint: 'e.g. 9876543210',
                                icon: Icons.phone_rounded,
                                keyboardType: TextInputType.phone,
                                maxLength: 10,
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return 'Phone number is required';
                                  }
                                  if (v.trim().length < 10) {
                                    return 'Enter a valid 10-digit number';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 12),
                              _DeliveryField(
                                controller: _addressCtrl,
                                label: 'Full Delivery Address',
                                hint:
                                    'Flat/House No, Street, Area, City, PIN',
                                icon: Icons.home_rounded,
                                keyboardType: TextInputType.streetAddress,
                                maxLines: 3,
                                validator: (v) =>
                                    (v == null || v.trim().isEmpty)
                                        ? 'Delivery address is required'
                                        : null,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ── Order Items ───────────────────────────────────
                        _SectionCard(
                          title: 'Order Items (${cart.totalQuantity} units)',
                          icon: Icons.shopping_bag_rounded,
                          child: Column(
                            children: cart.items
                                .map((item) => _OrderItemRow(item: item))
                                .toList(),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ── Price Breakdown ───────────────────────────────
                        _SectionCard(
                          title: 'Price Details',
                          icon: Icons.receipt_rounded,
                          child: Column(
                            children: [
                              _PriceRow(
                                label: 'Subtotal',
                                value: '₹${cart.subtotal.toStringAsFixed(0)}',
                              ),
                              const SizedBox(height: 8),
                              _PriceRow(
                                label: 'Delivery Charges',
                                value: cart.deliveryCharge == 0
                                    ? 'FREE'
                                    : '₹${cart.deliveryCharge.toStringAsFixed(0)}',
                                valueColor: cart.deliveryCharge == 0
                                    ? AppColors.success
                                    : null,
                              ),
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 10),
                                child: Divider(),
                              ),
                              _PriceRow(
                                label: 'Total Payable',
                                value:
                                    '₹${cart.grandTotal.toStringAsFixed(0)}',
                                isBold: true,
                                valueFontSize: 18,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // ── Payment Method ────────────────────────────────
                        _SectionCard(
                          title: 'Payment Method',
                          icon: Icons.payments_rounded,
                          child: Column(
                            children: [
                              _PaymentOption(
                                label: AppConstants.paymentCOD,
                                icon: Icons.money_rounded,
                                subtitle: 'Pay when your order arrives',
                                isSelected:
                                    _selectedPayment == AppConstants.paymentCOD,
                                onTap: () => setState(
                                  () => _selectedPayment =
                                      AppConstants.paymentCOD,
                                ),
                              ),
                              const SizedBox(height: 10),
                              _PaymentOption(
                                label: AppConstants.paymentUPI,
                                icon: Icons.account_balance_wallet_rounded,
                                subtitle: 'Demo simulation only',
                                isSelected:
                                    _selectedPayment == AppConstants.paymentUPI,
                                onTap: () => setState(
                                  () => _selectedPayment =
                                      AppConstants.paymentUPI,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),

                // ── Bottom Action Bar ─────────────────────────────────────
                Container(
                  padding: EdgeInsets.fromLTRB(
                    16,
                    12,
                    16,
                    12 + MediaQuery.of(context).padding.bottom,
                  ),
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 12,
                        offset: Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomButton(
                        label: _selectedPayment == AppConstants.paymentUPI
                            ? 'Pay ₹${cart.grandTotal.toStringAsFixed(0)} via UPI'
                            : 'Confirm Order · ₹${cart.grandTotal.toStringAsFixed(0)}',
                        icon: _selectedPayment == AppConstants.paymentUPI
                            ? Icons.qr_code_rounded
                            : Icons.check_circle_outline_rounded,
                        isLoading: _isPlacingOrder,
                        onPressed: () => _handlePaymentAndOrder(context),
                      ),
                      const SizedBox(height: 10),
                      CustomButton(
                        label: 'Cancel',
                        icon: Icons.close_rounded,
                        variant: ButtonVariant.outlined,
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ─── Delivery field ────────────────────────────────────────────────────────

class _DeliveryField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  final TextInputType keyboardType;
  final int maxLines;
  final int? maxLength;
  final String? Function(String?)? validator;

  const _DeliveryField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    required this.keyboardType,
    this.maxLines = 1,
    this.maxLength,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      maxLength: maxLength,
      validator: validator,
      style: const TextStyle(fontSize: 14, color: AppColors.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintStyle:
            const TextStyle(fontSize: 13, color: AppColors.textHint),
        prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
        filled: true,
        fillColor: AppColors.background,
        counterText: '',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: AppColors.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: AppColors.error, width: 2),
        ),
      ),
    );
  }
}

// ─── Helper widgets ────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Row(
            children: [
              Icon(icon, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _OrderItemRow extends StatelessWidget {
  final CartItem item;

  const _OrderItemRow({required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: item.product.imageUrl,
              width: 44,
              height: 44,
              fit: BoxFit.cover,
              errorWidget: (_, __, ___) => Container(
                color: AppColors.shimmerBase,
                child: const Icon(Icons.image, size: 20,
                    color: AppColors.textHint),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              item.product.name,
              style: const TextStyle(
                  fontSize: 13, color: AppColors.textPrimary),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '×${item.quantity}',
            style: const TextStyle(
                fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(width: 8),
          Text(
            '₹${item.totalPrice.toStringAsFixed(0)}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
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
            color: valueColor ??
                (isBold ? AppColors.primary : AppColors.textPrimary),
          ),
        ),
      ],
    );
  }
}

class _PaymentOption extends StatelessWidget {
  final String label;
  final IconData icon;
  final String subtitle;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentOption({
    required this.label,
    required this.icon,
    required this.subtitle,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity(0.06)
              : AppColors.background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.1)
                    : AppColors.border.withOpacity(0.5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isSelected
                    ? AppColors.primary
                    : AppColors.textSecondary,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.primary,
                size: 22,
              )
            else
              const Icon(
                Icons.radio_button_unchecked_rounded,
                color: AppColors.border,
                size: 22,
              ),
          ],
        ),
      ),
    );
  }
}
