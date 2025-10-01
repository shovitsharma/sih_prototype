import 'package:flutter/material.dart';

class TransporterSelectionScreen extends StatelessWidget {
  const TransporterSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select a Transporter'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // In a real app, this list would be fetched from a database
          _buildTransporterCard(
            context,
            name: 'Gupta Logistics',
            rating: 4.8,
            price: '₹2,500',
            eta: '2 days',
          ),
          _buildTransporterCard(
            context,
            name: 'Sharma Transport Co.',
            rating: 4.5,
            price: '₹2,800',
            eta: '2-3 days',
          ),
          _buildTransporterCard(
            context,
            name: 'Singh Freight Services',
            rating: 4.9,
            price: '₹2,350',
            eta: '1-2 days',
          ),
        ],
      ),
    );
  }

  Widget _buildTransporterCard(BuildContext context, {required String name, required double rating, required String price, required String eta}) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                Text('$rating', style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 16),
                const Icon(Icons.timer_outlined, color: Colors.grey, size: 20),
                const SizedBox(width: 4),
                Text('ETA: $eta'),
              ],
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(price, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
                ElevatedButton(
                  onPressed: () {
                    // Logic to finalize the deal with the selected transporter
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Deal completed with $name!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                  child: const Text('Choose & Complete'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
