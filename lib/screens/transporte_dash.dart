import 'package:flutter/material.dart';
import 'package:sih_final/screens/delivered.dart';

// --- DATA MODEL (for display purposes) ---
class DeliveryJob {
  final String orderId;
  final String pickupAddress;
  final String deliveryAddress;
  final String itemsSummary; // e.g., "50kg Tomatoes, 10 crates Apples"
  final String status;

  const DeliveryJob({
    required this.orderId,
    required this.pickupAddress,
    required this.deliveryAddress,
    required this.itemsSummary,
    required this.status,
  });
}

// --- MAIN SCREEN WIDGET ---
class TransporterDashboardScreen extends StatelessWidget {
  const TransporterDashboardScreen({super.key});

  // Mock data for the transporter's delivery jobs
  final List<DeliveryJob> _deliveryJobs = const [
    DeliveryJob(
      orderId: 'ORD-101',
      pickupAddress: 'Nashik Farms, Maharashtra',
      deliveryAddress: 'Mumbai Central Market, Maharashtra',
      itemsSummary: '50 sacks of Onions',
      status: 'Pending Pickup',
    ),
    DeliveryJob(
      orderId: 'ORD-102',
      pickupAddress: 'Ooty Hills, Tamil Nadu',
      deliveryAddress: 'Chennai Wholesale, Tamil Nadu',
      itemsSummary: '100kg of Carrots',
      status: 'Pending Pickup',
    ),
    DeliveryJob(
      orderId: 'ORD-103',
      pickupAddress: 'Himalayan Orchards, Himachal Pradesh',
      deliveryAddress: 'Delhi Azadpur Mandi, Delhi',
      itemsSummary: '20 crates of Apples',
      status: 'In Transit',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Deliveries'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _deliveryJobs.length,
        itemBuilder: (context, index) {
          final job = _deliveryJobs[index];
          return JobCard(
            job: job,
            onTap: () {
              // Navigate to the detail screen for the selected job
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DeliveryDetailScreen(job: job)),
              );
            },
          );
        },
      ),
    );
  }
}

// A reusable card widget to display a single delivery job
class JobCard extends StatelessWidget {
  final DeliveryJob job;
  final VoidCallback onTap;

  const JobCard({super.key, required this.job, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 3,
      shadowColor: Colors.grey.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    job.orderId,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.green),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: job.status == 'In Transit' ? Colors.orange.shade100 : Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      job.status,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: job.status == 'In Transit' ? Colors.orange.shade800 : Colors.blue.shade800,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 24),
              _buildAddressRow(Icons.arrow_upward, 'PICKUP', job.pickupAddress),
              const SizedBox(height: 16),
              _buildAddressRow(Icons.arrow_downward, 'DELIVERY', job.deliveryAddress),
              const SizedBox(height: 16),
              Text(
                job.itemsSummary,
                style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddressRow(IconData icon, String label, String address) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.grey, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(address, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }
}
