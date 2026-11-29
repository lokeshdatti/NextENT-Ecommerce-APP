# ShopEase – E-Commerce Mobile Application

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)](https://dart.dev)
[![Material Design 3](https://img.shields.io/badge/Material_Design-3-7C4DFF)](https://m3.material.io/)
[![State Management](https://img.shields.io/badge/State_Management-Provider-blue)](https://pub.dev/packages/provider)
[![Storage](https://img.shields.io/badge/Storage-SharedPreferences-orange)](https://pub.dev/packages/shared_preferences)

---

## 📖 Project Overview

**ShopEase** is a complete, fully functional Flutter-based e-commerce Android mobile application designed to showcase a seamless online shopping experience. It features comprehensive product browsing across diverse categories, real-time search and filter capabilities, a persistent cart management workflow, simulated multi-mode checkout (Cash on Delivery & simulated UPI), and detailed order tracking with local persistence.

---

## 🎯 Objectives

- **Demonstrate Flutter & Dart Fundamentals**: Implement clean, idiomatic Dart code leveraging modern language features and sound null safety.
- **Modern UI/UX Design**: Deliver an intuitive, responsive interface adhering strictly to Google Material Design 3 guidelines.
- **Predictable State Management**: Utilize `provider` for reactive state changes and predictable data flow between components.
- **Local Data Persistence**: Maintain cart items and historical orders using `shared_preferences` without requiring complex database infrastructure.
- **Clean Architecture & Modularity**: Separate concerns into clear architectural layers (models, data sources, providers, services, screens, and reusable widgets) for high testability and maintainability.

---

## 🛠 Technologies Used

- **Framework**: [Flutter 3.x](https://flutter.dev/) (SDK `>=3.0.0 <4.0.0`)
- **Language**: [Dart 3.x](https://dart.dev/)
- **UI Design System**: Material Design 3 (Material You)
- **State Management**: [`provider: ^6.1.2`](https://pub.dev/packages/provider)
- **Local Storage**: [`shared_preferences: ^2.3.2`](https://pub.dev/packages/shared_preferences)
- **Image Caching & Network Loading**: [`cached_network_image: ^3.4.1`](https://pub.dev/packages/cached_network_image)
- **Localization & Formatting**: [`intl: ^0.19.0`](https://pub.dev/packages/intl) (for currency and timestamp formatting)
- **Identifier Generation**: [`uuid: ^4.5.1`](https://pub.dev/packages/uuid) (for unique order identifiers)
- **Icons**: [`cupertino_icons: ^1.0.8`](https://pub.dev/packages/cupertino_icons) & Material Icons

---

## ✨ Features

- **Product Catalog**: Curated list of 15 sample products across 5 distinct categories (Electronics, Fashion, Home & Kitchen, Books, and Beauty).
- **Search & Category Filtering**: Instant real-time search queries and category chip filtering.
- **Product Details**: High-resolution image preview, pricing, stock indicator, detailed description, and an interactive quantity selector.
- **Persistent Shopping Cart**: Add, increment, decrement, and dismiss-to-delete items with instant subtotal and tax calculation, preserved across application restarts.
- **Flexible Checkout & Payments**: Complete checkout overview supporting **Cash on Delivery (COD)** and **Simulated UPI** payment flows.
- **Order Tracking & History**: Instant generation of unique human-readable order references (e.g., `SE-XXXXXXXX`), order summary screen, and an order history tab backed by local storage.
- **Bottom Navigation**: Unified 5-tab navigation bar providing quick switching between:
  1. **Home**
  2. **Categories**
  3. **Cart** (with dynamic badge count)
  4. **My Orders**
  5. **Profile**

---

## 📱 Application Screenshots

> *Screenshots will be added after build.*
> ## Screenshots

![Home](Home.png.jpeg)

![Checkout](Checkout.png.jpeg)

![My Cart](MyCart.png.jpeg)

![My Orders](MyOrders.png.jpeg)

![Order Success](Order_Success.png.jpeg)

---

## 📂 Project Folder Structure

```
lib/
  main.dart
  models/
    product.dart
    cart_item.dart
    order.dart
    order_item.dart
  data/
    sample_products.dart
  providers/
    cart_provider.dart
    order_provider.dart
  screens/
    home_screen.dart
    category_screen.dart
    product_details_screen.dart
    cart_screen.dart
    checkout_screen.dart
    payment_screen.dart
    order_success_screen.dart
    my_orders_screen.dart
    order_details_screen.dart
    profile_screen.dart
  widgets/
    product_card.dart
    category_item.dart
    cart_item_card.dart
    order_card.dart
    custom_button.dart
    empty_state.dart
  services/
    storage_service.dart
  utils/
    app_colors.dart
    app_theme.dart
    app_constants.dart
```

---

## 🚀 Installation Instructions

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (version 3.0.0 or higher)
- [Android Studio](https://developer.android.com/studio) or [VS Code](https://code.visualstudio.com/) with Flutter/Dart extensions
- Android SDK (API level 21 or higher)

### Setup Steps
```bash
# 1. Clone the repository
git clone <repository-url>

# 2. Navigate to project root
cd shopease

# 3. Fetch dependencies
flutter pub get

# 4. Run the application
flutter run
```

---

## 💻 How to Run

### Running on an Android Emulator
1. Launch Android Studio and open the **Virtual Device Manager**.
2. Start an Android Virtual Device (AVD) running Android 8.0 (API 26) or above.
3. Verify device connection:
   ```bash
   flutter devices
   ```
4. Run the debug build:
   ```bash
   flutter run
   ```

### Running on a Physical Android Device
1. Enable **Developer Options** and **USB Debugging** on your Android smartphone.
2. Connect your device via USB cable.
3. Confirm the connection using `flutter devices`.
4. Deploy the app:
   ```bash
   flutter run -d <device-id>
   ```

### Building Release APK
To compile an optimized, standalone production APK:
```bash
flutter build apk --release
```
The output APK file will be located at:
`build/app/outputs/flutter-apk/app-release.apk`

---

## 🔄 Sample Application Workflow

The end-to-end user journey follows an intuitive e-commerce funnel:

```
[ Browse Catalog / Search ]
            ↓
[ View Product Details & Select Quantity ]
            ↓
[ Add to Cart ]
            ↓
[ Review Cart & Manage Quantities ]
            ↓
[ Proceed to Checkout (Enter Shipping Details) ]
            ↓
[ Select Payment Method (COD / Simulated UPI) ]
            ↓
[ Order Confirmation Screen (View Unique Order ID) ]
            ↓
[ Persistent Order History in "My Orders" Tab ]
```

1. **Browse**: Explore featured items or filter by categories from the Home screen.
2. **Search**: Search for specific products using keyword matching.
3. **Product Inspection**: Tap any product card to see its full description, pricing, and ratings.
4. **Cart Management**: Add items to the cart; adjust counts directly in the cart screen or swipe left to remove an item.
5. **Checkout**: Tap **Proceed to Checkout**, review address and price breakdown.
6. **Payment**: Select Cash on Delivery or simulated UPI.
7. **Order Success**: Receive immediate order confirmation with a unique `SE-XXXXXXXX` tracking ID.
8. **My Orders**: Revisit past orders anytime with persistence across sessions.

---

## 💾 Data Storage Approach

ShopEase utilizes `SharedPreferences` via a dedicated `StorageService` layer to achieve offline persistence without overhead:
- **Cart Serialization**: Cart items are serialized into JSON strings and stored under the `'cart_items'` preferences key whenever modified.
- **Order History Serialization**: Placed orders, along with their nested line items and statuses, are serialized into structured JSON arrays and saved under the `'orders'` key.
- **Hydration on Startup**: When `CartProvider` and `OrderProvider` initialize, they asynchronously query `StorageService` to rehydrate state into memory, ensuring a continuous experience between app closures and restarts.

---

## ⚠️ Limitations

- **No Remote Backend/API**: Data is loaded from local sample datasets rather than dynamic REST or GraphQL endpoints.
- **No User Authentication**: No user login/sign-up; user session is single-tenant and local.
- **Simulated Payment Gateway**: UPI payment processing is mocked to demonstrate UI feedback loops without live financial transaction processing.
- **Image Network Dependency**: Product imagery relies on high-resolution Unsplash URLs and requires an active internet connection to load and cache initially.

---

## 🔮 Future Enhancements

- **Full Backend Integration**: Connect to Node.js / Firebase / Supabase RESTful APIs for real-time inventory and orders.
- **User Authentication**: Implement email/password, Google Sign-In, and biometric authentication.
- **Production Payment Gateways**: Integrate Stripe, Razorpay, or Google Pay SDKs.
- **Wishlist & Favorites**: Add a personalized wishlist tab with instant toggle actions.
- **Customer Reviews & Ratings**: Allow users to leave product feedback and star ratings.
- **Push Notifications**: Integrate Firebase Cloud Messaging (FCM) for live shipping status updates and promotional alerts.
  🎥 Live Project Demo

## 🎥 Live Project Demo

[▶️ Watch Live Demo](./Live%20Demo.mp4)
