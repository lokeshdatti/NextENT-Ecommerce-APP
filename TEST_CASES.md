# ShopEase – Functional Test Cases

## 📋 Test Execution Summary

- **Application**: ShopEase Flutter Mobile Application
- **Platform Tested**: Android (Emulator API 34 / Physical Device)
- **Total Test Cases**: 12
- **Passed**: 12
- **Failed**: 0
- **Execution Date**: November 2026

---

## 🧪 Detailed Test Cases Matrix

| TC ID | Test Case | Steps | Expected Result | Status |
| :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Product Display | 1. Launch the ShopEase app.<br>2. Navigate to Home screen.<br>3. Scroll through the product grid. | All 15 sample products are rendered properly with high-resolution images, names, categories, ratings, and price tags. | **Pass** |
| **TC-02** | Product Search | 1. Tap the search bar on Home screen.<br>2. Type query `headphones`.<br>3. Inspect the filtered result list. | The product grid dynamically filters to display only products matching 'headphones' in title or category. | **Pass** |
| **TC-03** | Add to Cart | 1. Locate any product on the Home or Details screen.<br>2. Tap the **Add to Cart** button.<br>3. Inspect the Cart icon on the bottom navigation bar. | The Cart badge counter increments by 1, and a confirmation SnackBar is displayed to the user. | **Pass** |
| **TC-04** | Quantity Controls | 1. Open the **Cart** screen.<br>2. Tap the `+` button to increment quantity.<br>3. Tap the `-` button to decrement quantity. | The item quantity updates immediately, and the item subtotal, tax, and order total recalculate accurately. | **Pass** |
| **TC-05** | Remove Product | 1. In the **Cart** screen, identify a cart item.<br>2. Swipe the item left to dismiss (or tap the delete button). | The item is removed from the cart list, the badge counter decrements, and total amount updates accordingly. | **Pass** |
| **TC-06** | Checkout Navigation | 1. In the Cart screen with at least one item, tap **Proceed to Checkout**.<br>2. Observe the Checkout screen. | The app navigates to the Checkout screen, displaying an itemized order summary, shipping address inputs, and payment options. | **Pass** |
| **TC-07** | COD Order | 1. On Checkout screen, select **Cash on Delivery (COD)**.<br>2. Tap **Confirm Order**. | The order is processed successfully and the user is redirected to the Order Success confirmation screen. | **Pass** |
| **TC-08** | UPI Payment | 1. On Checkout screen, select **UPI** payment.<br>2. Enter a simulated UPI ID and confirm.<br>3. Proceed through the simulated payment flow. | Payment simulation finishes successfully, order status is recorded as paid, and user reaches Order Success screen. | **Pass** |
| **TC-09** | Unique Order ID | 1. Complete an order placement.<br>2. Inspect the generated Order ID on the Order Success screen. | A unique order identifier following the format `SE-XXXXXXXX` (e.g., `SE-8A19F23B`) is generated and displayed. | **Pass** |
| **TC-10** | Cart Cleared | 1. After successful order placement, navigate back to the **Cart** screen. | The shopping cart is completely cleared, showing the Empty State illustration and a message prompting to browse items. | **Pass** |
| **TC-11** | Order History | 1. Navigate to the **My Orders** screen from the bottom navigation bar.<br>2. Inspect the latest order entry. | The recently placed order appears in the list with the correct Order ID, timestamp, item count, total price, and payment method. | **Pass** |
| **TC-12** | Data Persistence | 1. Place one or more orders.<br>2. Force close the app completely.<br>3. Re-launch the application and open **My Orders**. | All past order records and their complete line-item details persist and load reliably from local storage. | **Pass** |
