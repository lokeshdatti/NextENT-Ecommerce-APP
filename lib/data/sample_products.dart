// lib/data/sample_products.dart
// Static product catalog with 15 sample products across 5 categories.
// Images use Picsum Photos (stable, no API key needed) with specific IDs
// that map to appropriate product images.

import '../models/product.dart';

class SampleProducts {
  SampleProducts._();

  static const List<Product> products = [
    // ─── ELECTRONICS ──────────────────────────────────────────────────────────
    Product(
      id: 'elec_001',
      name: 'Wireless Noise-Cancelling Headphones',
      description:
          'Premium over-ear headphones with active noise cancellation, '
          '30-hour battery life, and crystal-clear audio. Foldable design '
          'with memory foam ear cushions for all-day comfort.',
      price: 4999.00,
      imageUrl: 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400&q=80',
      category: 'Electronics',
      rating: 4.5,
      reviewCount: 2341,
    ),
    Product(
      id: 'elec_002',
      name: 'Smart Fitness Watch',
      description:
          'Track your health with this sleek smartwatch featuring heart rate '
          'monitoring, SpO2 sensor, 7-day battery, GPS, and 50+ sport modes. '
          'Compatible with Android and iOS.',
      price: 3499.00,
      imageUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=400&q=80',
      category: 'Electronics',
      rating: 4.3,
      reviewCount: 1876,
    ),
    Product(
      id: 'elec_003',
      name: 'Portable Bluetooth Speaker',
      description:
          'Waterproof (IPX7) portable speaker with 360° surround sound, '
          '12-hour playtime, and built-in microphone. Perfect for outdoor adventures.',
      price: 2199.00,
      imageUrl: 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=400&q=80',
      category: 'Electronics',
      rating: 4.4,
      reviewCount: 987,
    ),
    Product(
      id: 'elec_004',
      name: 'USB-C Laptop Stand & Hub',
      description:
          'Ergonomic aluminum laptop stand with 7-in-1 USB-C hub. '
          'Includes 4K HDMI, 3× USB-A, SD card reader, and 100W PD charging. '
          'Universal compatibility.',
      price: 1899.00,
      imageUrl: 'https://images.unsplash.com/photo-1593642632559-0c6d3fc62b89?w=400&q=80',
      category: 'Electronics',
      rating: 4.2,
      reviewCount: 654,
    ),

    // ─── FASHION ──────────────────────────────────────────────────────────────
    Product(
      id: 'fash_001',
      name: 'Men\'s Slim Fit Casual Shirt',
      description:
          'Premium cotton blend slim-fit shirt with modern spread collar. '
          'Wrinkle-resistant fabric that keeps you looking sharp all day. '
          'Available in multiple colors.',
      price: 899.00,
      imageUrl: 'https://images.unsplash.com/photo-1602810318383-e386cc2a3ccf?w=400&q=80',
      category: 'Fashion',
      rating: 4.1,
      reviewCount: 523,
    ),
    Product(
      id: 'fash_002',
      name: 'Women\'s Floral Summer Dress',
      description:
          'Lightweight chiffon summer dress with elegant floral pattern. '
          'A-line silhouette with adjustable straps and hidden pockets. '
          'Machine washable.',
      price: 1299.00,
      imageUrl: 'https://images.unsplash.com/photo-1515372039744-b8f02a3ae446?w=400&q=80',
      category: 'Fashion',
      rating: 4.6,
      reviewCount: 1102,
    ),
    Product(
      id: 'fash_003',
      name: 'Classic Denim Jacket',
      description:
          'Timeless denim jacket with button front closure, chest pockets, '
          'and side hand pockets. Relaxed fit in premium washed denim. '
          'A wardrobe staple for every season.',
      price: 1799.00,
      imageUrl: 'https://images.unsplash.com/photo-1495105787522-5334e3ffa0ef?w=400&q=80',
      category: 'Fashion',
      rating: 4.4,
      reviewCount: 788,
    ),

    // ─── ACCESSORIES ──────────────────────────────────────────────────────────
    Product(
      id: 'acc_001',
      name: 'Leather Bifold Wallet',
      description:
          'Handcrafted genuine leather bifold wallet with 6 card slots, '
          '2 currency pockets, and an ID window. RFID blocking technology '
          'protects your cards.',
      price: 649.00,
      imageUrl: 'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&q=80',
      category: 'Accessories',
      rating: 4.5,
      reviewCount: 2089,
    ),
    Product(
      id: 'acc_002',
      name: 'Polarised Aviator Sunglasses',
      description:
          'UV400 polarised aviator sunglasses with metal frame and spring hinges. '
          'Reduces glare for driving and outdoor activities. '
          'Comes with hard case and cleaning cloth.',
      price: 799.00,
      imageUrl: 'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=400&q=80',
      category: 'Accessories',
      rating: 4.3,
      reviewCount: 456,
    ),
    Product(
      id: 'acc_003',
      name: 'Canvas Tote Bag',
      description:
          'Eco-friendly heavy-duty canvas tote bag with reinforced handles '
          'and inner zip pocket. Fits a 15" laptop. Foldable and machine washable. '
          'Perfect for daily commute and grocery shopping.',
      price: 499.00,
      imageUrl: 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&q=80',
      category: 'Accessories',
      rating: 4.2,
      reviewCount: 331,
    ),

    // ─── HOME & LIVING ────────────────────────────────────────────────────────
    Product(
      id: 'home_001',
      name: 'Ceramic Planter Set (3 Pcs)',
      description:
          'Set of 3 minimalist ceramic planters in graduated sizes. '
          'Drainage holes with bamboo saucers included. Matte white finish '
          'that complements any interior décor style.',
      price: 999.00,
      imageUrl: 'https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=400&q=80',
      category: 'Home & Living',
      rating: 4.7,
      reviewCount: 892,
    ),
    Product(
      id: 'home_002',
      name: 'Scented Soy Candle Set',
      description:
          'Set of 4 hand-poured soy wax candles in relaxing fragrances: '
          'Lavender, Vanilla, Sandalwood, and Fresh Linen. '
          '45-hour burn time each. Gift-ready packaging.',
      price: 849.00,
      imageUrl: 'https://images.unsplash.com/photo-1602874801006-9e55f26feef4?w=400&q=80',
      category: 'Home & Living',
      rating: 4.8,
      reviewCount: 1243,
    ),
    Product(
      id: 'home_003',
      name: 'Stainless Steel Water Bottle',
      description:
          'Double-wall vacuum insulated 750ml water bottle. '
          'Keeps drinks cold for 24h and hot for 12h. '
          'BPA-free, leak-proof lid, and durable powder-coat finish.',
      price: 699.00,
      imageUrl: 'https://images.unsplash.com/photo-1602143407151-7111542de6e8?w=400&q=80',
      category: 'Home & Living',
      rating: 4.6,
      reviewCount: 3102,
    ),

    // ─── FOOTWEAR ─────────────────────────────────────────────────────────────
    Product(
      id: 'foot_001',
      name: 'Men\'s Running Sneakers',
      description:
          'Lightweight mesh running shoes with responsive foam midsole. '
          'Breathable upper, non-slip rubber outsole, and cushioned insole. '
          'Ideal for gym workouts and casual wear.',
      price: 2499.00,
      imageUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&q=80',
      category: 'Footwear',
      rating: 4.4,
      reviewCount: 1567,
    ),
    Product(
      id: 'foot_002',
      name: 'Women\'s Block Heel Sandals',
      description:
          'Elegant block-heel sandals with adjustable ankle strap and cushioned footbed. '
          'Synthetic leather upper with non-slip sole. '
          'Versatile enough for both office and casual outings.',
      price: 1599.00,
      imageUrl: 'https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&q=80',
      category: 'Footwear',
      rating: 4.3,
      reviewCount: 723,
    ),
  ];

  /// Returns products filtered by category name. 'All' returns everything.
  static List<Product> byCategory(String category) {
    if (category == 'All') return products;
    return products.where((p) => p.category == category).toList();
  }

  /// Returns products whose name or description contains the query (case-insensitive).
  static List<Product> search(String query) {
    final q = query.toLowerCase().trim();
    if (q.isEmpty) return products;
    return products
        .where(
          (p) =>
              p.name.toLowerCase().contains(q) ||
              p.description.toLowerCase().contains(q) ||
              p.category.toLowerCase().contains(q),
        )
        .toList();
  }
}
