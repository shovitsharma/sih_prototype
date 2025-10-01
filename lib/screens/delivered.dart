import 'package:flutter/material.dart';
import 'package:sih_final/screens/transporte_dash.dart'; // For the DeliveryJob model

class DeliveryDetailScreen extends StatefulWidget {
  final DeliveryJob job;
  const DeliveryDetailScreen({super.key, required this.job});

  @override
  State<DeliveryDetailScreen> createState() => _DeliveryDetailScreenState();
}

class _DeliveryDetailScreenState extends State<DeliveryDetailScreen> {
  bool _isQrGenerated = false;

  void _generateQrCode() {
    setState(() {
      _isQrGenerated = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Order: ${widget.job.orderId}'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // --- Delivery Details Card ---
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Delivery Details', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const Divider(height: 24),
                  _buildDetailRow('Pickup Location:', widget.job.pickupAddress),
                  _buildDetailRow('Delivery Location:', widget.job.deliveryAddress),
                  _buildDetailRow('Items:', widget.job.itemsSummary),
                  _buildDetailRow('Current Status:', widget.job.status),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // --- QR Code Section ---
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text('Delivery Confirmation', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text(
                    'Generate a QR code when you are ready to hand over the parcel. The retailer will scan this to confirm the delivery.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                  if (_isQrGenerated)
                    _buildQrCodeDisplay()
                  else
                    ElevatedButton.icon(
                      icon: const Icon(Icons.qr_code_2),
                      label: const Text('Generate Confirmation QR'),
                      onPressed: _generateQrCode,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                      ),
                    ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  // Helper widget to display the generated QR code
  Widget _buildQrCodeDisplay() {
    return Column(
      children: [
        // In a real app, you would use a package like `qr_flutter` to render this
        const Icon(Icons.qr_code_2, size: 180, color: Colors.black87),
        const SizedBox(height: 16),
        const Text(
          'Ready for scanning',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
        ),
      ],
    );
  }

  // Helper widget for a row in the details card
  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
