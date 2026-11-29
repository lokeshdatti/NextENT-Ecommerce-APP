// lib/screens/category_screen.dart
// Categories browser screen - shows all categories with product counts.

import 'package:flutter/material.dart';
import '../data/sample_products.dart';
import '../models/product.dart';
import '../utils/app_colors.dart';
import '../utils/app_constants.dart';
import '../widgets/product_card.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    if (_selectedCategory != null) {
      // Show products for selected category
      final products = SampleProducts.byCategory(_selectedCategory!);
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text(_selectedCategory!),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_rounded),
            onPressed: () => setState(() => _selectedCategory = null),
          ),
        ),
        body: GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.68,
          ),
          itemCount: products.length,
          itemBuilder: (_, i) => ProductCard(product: products[i]),
        ),
      );
    }

    // Show category list
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Categories'),
        automaticallyImplyLeading: false,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: AppConstants.categories.length - 1, // skip 'All'
        itemBuilder: (_, i) {
          final cat = AppConstants.categories[i + 1];
          final products = SampleProducts.byCategory(cat);

          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _CategoryCard(
              category: cat,
              productCount: products.length,
              previewProducts: products.take(3).toList(),
              onTap: () => setState(() => _selectedCategory = cat),
            ),
          );
        },
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final String category;
  final int productCount;
  final List<Product> previewProducts;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.productCount,
    required this.previewProducts,
    required this.onTap,
  });

  IconData _icon(String cat) {
    switch (cat) {
      case 'Electronics':
        return Icons.devices_rounded;
      case 'Fashion':
        return Icons.checkroom_rounded;
      case 'Accessories':
        return Icons.watch_rounded;
      case 'Home & Living':
        return Icons.home_rounded;
      case 'Footwear':
        return Icons.directions_walk_rounded;
      default:
        return Icons.grid_view_rounded;
    }
  }

  List<Color> _gradient(String cat) {
    switch (cat) {
      case 'Electronics':
        return [const Color(0xFF3F51B5), const Color(0xFF7C4DFF)];
      case 'Fashion':
        return [const Color(0xFFE91E63), const Color(0xFFFF5722)];
      case 'Accessories':
        return [const Color(0xFF009688), const Color(0xFF4CAF50)];
      case 'Home & Living':
        return [const Color(0xFFFF9800), const Color(0xFFFFEB3B)];
      case 'Footwear':
        return [const Color(0xFF795548), const Color(0xFFFF5722)];
      default:
        return [AppColors.primary, AppColors.secondary];
    }
  }

  @override
  Widget build(BuildContext context) {
    final gradient = _gradient(category);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 110,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: gradient.first.withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(_icon(category), color: Colors.white, size: 44),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    category,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$productCount product${productCount != 1 ? 's' : ''}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.white70,
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
