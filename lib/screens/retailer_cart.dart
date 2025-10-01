import 'package:flutter/material.dart';
import 'package:sih_final/screens/orderconfirm.dart';

class RetailerCartScreen extends StatelessWidget {
  const RetailerCartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // In a real app, this data would come from a Cart Provider
    const double subtotal = 15500.00;
    const double fees = 775.00;
    const double total = subtotal + fees;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
        elevation: 0,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                // Mock data representing items in the cart
                _buildCartItem(
                  imageUrl: 'https://i.imgur.com/example_apples.png',
                  title: 'Himalayan Apples',
                  quantity: '10 crates',
                  price: 8000,
                ),
                _buildCartItem(
                  imageUrl: 'https://i.imgur.com/example_potatoes.png',
                  title: 'Potatoes (Agra)',
                  quantity: '5 sacks (250kg)',
                  price: 7500,
                ),
              ],
            ),
          ),
          // --- Price Summary and Checkout Button ---
          Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 10,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildPriceRow('Subtotal:', '₹${subtotal.toStringAsFixed(2)}'),
                const SizedBox(height: 8),
                _buildPriceRow('Taxes & Fees:', '₹${fees.toStringAsFixed(2)}'),
                const Divider(height: 32),
                _buildPriceRow(
                  'Total:',
                  '₹${total.toStringAsFixed(2)}',
                  isTotal: true,
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    // Navigate to the order confirmation and transporter selection page
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const OrderConfirmationScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  child: const Text('Proceed to Checkout'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  /// Helper widget to build a single item in the cart list.
  Widget _buildCartItem({
    required String imageUrl,
    required String title,
    required String quantity,
    required double price,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shadowColor: Colors.grey.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(quantity, style: const TextStyle(color: Colors.grey, fontSize: 14)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Text(
              '₹${price.toStringAsFixed(0)}',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  /// Helper widget for displaying rows in the price summary.
  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    final style = TextStyle(
      fontSize: isTotal ? 22 : 18,
      fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
      color: isTotal ? Colors.green : Colors.black87,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style.copyWith(fontWeight: isTotal ? FontWeight.bold : FontWeight.w500)),
        Text(value, style: style),
      ],
    );
  }
}

