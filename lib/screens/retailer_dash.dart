import 'package:flutter/material.dart';
import 'package:sih_final/screens/retailer_cart.dart';

// --- DATA MODEL (for display purposes) ---
class Product {
  final String name;
  final double price;
  final String unit;
  final String imageUrl;
  final String category;

  const Product({
    required this.name,
    required this.price,
    required this.unit,
    required this.imageUrl,
    required this.category,
  });
}

// --- MAIN SCREEN WIDGET ---
class RetailerProductsScreen extends StatelessWidget {
  const RetailerProductsScreen({super.key});

  // Mock data for a visually rich UI
  final List<Product> _products = const [
    Product(name: 'Himalayan Apples', price: 8000, unit: '/ 10 crates', imageUrl: 'https://i.imgur.com/example_apples.png', category: 'Fruits'),
    Product(name: 'Fresh Organic Tomatoes', price: 4500, unit: '/ 50kg crate', imageUrl: 'https://i.imgur.com/example_tomatoes.png', category: 'Vegetables'),
    Product(name: 'Potatoes (Agra)', price: 1500, unit: '/ 50kg sack', imageUrl: 'https://i.imgur.com/example_potatoes.png', category: 'Vegetables'),
    Product(name: 'Basmati Rice (Premium)', price: 12000, unit: '/ 100kg lot', imageUrl: 'https://i.imgur.com/example_rice.png', category: 'Grains'),
    Product(name: 'Carrots (Ooty)', price: 3000, unit: '/ 50kg sack', imageUrl: 'https://i.imgur.com/example_carrots.png', category: 'Vegetables'),
    Product(name: 'Onions (Nashik)', price: 2200, unit: '/ 50kg sack', imageUrl: 'https://i.imgur.com/example_onions.png', category: 'Vegetables'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farm Products Marketplace'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, size: 28),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RetailerCartScreen()),
              );
            },
          ),
        ],
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: _buildHeader(),
            ),
          ];
        },
        body: _buildProductGrid(),
      ),
    );
  }

  // --- UI HELPER WIDGETS ---

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Find Fresh Produce in Bulk',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            'High-quality products sourced directly from farmers.',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          const SizedBox(height: 24),
          const TextField(
            decoration: InputDecoration(
              hintText: 'Search by product name...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12.0)),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Color(0xFFF0F1F5),
            ),
          ),
          const SizedBox(height: 24),
          _buildCategoryFilters(),
        ],
      ),
    );
  }

  Widget _buildCategoryFilters() {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildFilterChip('All', isSelected: true),
          _buildFilterChip('Vegetables'),
          _buildFilterChip('Fruits'),
          _buildFilterChip('Grains'),
          _buildFilterChip('Spices'),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, {bool isSelected = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Chip(
        label: Text(label),
        backgroundColor: isSelected ? Colors.green : Colors.grey[200],
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: FontWeight.bold,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }

  Widget _buildProductGrid() {
    return GridView.builder(
      padding: const EdgeInsets.all(16.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.7,
      ),
      itemCount: _products.length,
      itemBuilder: (context, index) {
        return ProductCard(product: _products[index]);
      },
    );
  }
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shadowColor: Colors.grey.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
              child: Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Icon(Icons.agriculture_outlined, size: 50, color: Colors.grey),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  product.category,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₹${product.price.toStringAsFixed(0)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.green,
                      ),
                    ),
                    Text(
                      product.unit,
                      style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                      textAlign: TextAlign.right,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

