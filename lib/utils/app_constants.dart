// lib/utils/app_constants.dart
// Global application constants.

class AppConstants {
  AppConstants._();

  // App info
  static const String appName = 'ShopEase';
  static const String appVersion = '1.0.0';
  static const String appTagline = 'Shop Smarter, Live Better';

  // Storage keys (SharedPreferences)
  static const String cartKey = 'shopease_cart_data';
  static const String ordersKey = 'shopease_orders_data';

  // Delivery charges
  static const double freeDeliveryThreshold = 999.0;
  static const double deliveryCharge = 49.0;

  // Pagination
  static const int productsPerPage = 20;

  // Product categories
  static const List<String> categories = [
    'All',
    'Electronics',
    'Fashion',
    'Accessories',
    'Home & Living',
    'Footwear',
  ];

  // Order statuses
  static const String orderStatusPlaced = 'Placed';
  static const String orderStatusProcessing = 'Processing';
  static const String orderStatusShipped = 'Shipped';
  static const String orderStatusDelivered = 'Delivered';

  // Payment methods
  static const String paymentCOD = 'Cash on Delivery';
  static const String paymentUPI = 'UPI Payment';

  // Snackbar durations
  static const Duration snackbarDuration = Duration(seconds: 2);

  // Animation durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 350);
}
