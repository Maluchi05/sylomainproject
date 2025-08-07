import 'package:flutter/material.dart';
import 'package:sylo/view/widgets/saved_products.dart';

// Make sure this model exists in your project
class ProductModel {
  final String imagePath;
  final String name;
  final String rating;
  final String price;

  ProductModel({
    required this.imagePath,
    required this.name,
    required this.rating,
    required this.price,
  });
}

class ProductGrid extends StatelessWidget {
  final List<ProductModel> products;

  const ProductGrid({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(), // Allows outer scroll
      padding: const EdgeInsets.all(8),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.7, // Adjust as needed for your card height
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        return SavedProducts(
          imagePath: product.imagePath,
          productName: product.name,
          rating: product.rating,
          price: product.price,
          onTapFavorite: () {
            // Handle favorite toggle
          },
          onTapCard: () {
            // Navigate to product detail page or similar
          },
        );
      },
    );
  }
}
