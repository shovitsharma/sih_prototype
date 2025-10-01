import 'package:flutter/material.dart';

// --- DATA MODELS (DEFINITIONS) ---

// An enum to clearly define the status of a product.
enum ProductStatus { forSale, sold }

// A data class to hold all the information about a farmer's product.
class FarmerProduct {
  final String name;
  final double price;
  final String unit;
  final String imageUrl;
  final ProductStatus status;

  const FarmerProduct({
    required this.name,
    required this.price,
    required this.unit,
    required this.imageUrl,
    required this.status,
  });
}

// --- THE SCREEN WIDGET ---

class FarmerProductsScreen extends StatelessWidget {
  const FarmerProductsScreen({super.key});

  // Mock data to simulate the farmer's product listings.
  // In a real app, this data would be fetched from a database.
  final List<FarmerProduct> _products = const [
    FarmerProduct(name: 'Fresh Organic Tomatoes', price: 120, unit: '/ kg', imageUrl: 'lib/assets/images/tomatoes.jpg', status: ProductStatus.forSale),
    FarmerProduct(name: 'Himalayan Apples', price: 250, unit: '/ kg', imageUrl: 'lib/assets/images/apples.jpg', status: ProductStatus.forSale),
    FarmerProduct(name: 'Onions (Nashik)', price: 60, unit: '/ kg', imageUrl: 'lib/assets/images/onions.jpg', status: ProductStatus.sold),
    FarmerProduct(name: 'Wheat Grain', price: 500, unit: '/ 20kg', imageUrl: 'lib/assets/images/wheat', status: ProductStatus.sold),
    FarmerProduct(name: 'Carrots (Ooty)', price: 80, unit: '/ kg', imageUrl: 'lib/assets/images/carrots.jpg', status: ProductStatus.forSale),
  ];

  @override
  Widget build(BuildContext context) {
    // Filter the products into two separate lists based on their status.
    final forSaleProducts = _products.where((p) => p.status == ProductStatus.forSale).toList();
    final soldProducts = _products.where((p) => p.status == ProductStatus.sold).toList();

    // DefaultTabController is the easiest way to coordinate a TabBar and a TabBarView.
    return DefaultTabController(
      length: 2, // The number of tabs
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Products'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'For Sale'),
              Tab(text: 'Sold'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // The content for the "For Sale" tab
            _buildProductGrid(context, forSaleProducts),
            // The content for the "Sold" tab
            _buildProductGrid(context, soldProducts),
          ],
        ),
      ),
    );
  }

  /// A helper method to build the grid of product cards for each tab.
  Widget _buildProductGrid(BuildContext context, List<FarmerProduct> products) {
    // Show a message if there are no products in the list.
    if (products.isEmpty) {
      return const Center(child: Text('No products in this category yet.'));
    }
    // Use a GridView.builder for efficient scrolling with a large number of items.
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // Two cards per row
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.8, // Adjust the card's height-to-width ratio
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        return ProductCard(product: products[index]);
      },
    );
  }
}

/// A reusable widget for displaying a single product in a styled card.
class ProductCard extends StatelessWidget {
  final FarmerProduct product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.antiAlias, // Ensures the image respects the rounded corners
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Image.network(
              product.imageUrl,
              fit: BoxFit.cover,
              // Show a placeholder icon if the image fails to load
              errorBuilder: (context, error, stackTrace) => const Center(
                child: Icon(Icons.agriculture_outlined, size: 40, color: Colors.grey),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '₹${product.price.toStringAsFixed(2)} ${product.unit}',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

