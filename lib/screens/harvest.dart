import 'package:flutter/material.dart';
import 'package:sih_final/screens/farmer_product.dart';

class HarvestUploadScreen extends StatefulWidget {
  const HarvestUploadScreen({super.key});

  @override
  State<HarvestUploadScreen> createState() => _HarvestUploadScreenState();
}

class _HarvestUploadScreenState extends State<HarvestUploadScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isUploading = false;

  void _uploadHarvest() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isUploading = true;
      });
      // Simulate network delay for upload
      await Future.delayed(const Duration(seconds: 3));
      setState(() {
        _isUploading = false;
      });

      // Navigate to the product listings page on success
      Navigator.of(context).push(
        MaterialPageRoute(builder: (context) => const FarmerProductsScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Harvest Details'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'List a New Product',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Fill in the details below to list your harvest for sale.',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Product Name (e.g., Organic Tomatoes)'),
                validator: (v) => v!.isEmpty ? 'Please enter a product name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Price (e.g., 120)'),
                keyboardType: TextInputType.number,
                validator: (v) => v!.isEmpty ? 'Please enter a price' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Unit (e.g., / kg)'),
                validator: (v) => v!.isEmpty ? 'Please enter a unit' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Location (e.g., Nashik, Maharashtra)'),
                validator: (v) => v!.isEmpty ? 'Please enter the location' : null,
              ),
              const SizedBox(height: 24),
              // Dummy Image Upload
              GestureDetector(
                onTap: () {
                  // In a real app, this would open an image picker
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Image picker would open here.')),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.camera_alt_outlined, color: Colors.grey),
                      const SizedBox(width: 8),
                      const Text('Upload Image of Harvest', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              _isUploading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _uploadHarvest,
                      child: const Text('Upload and List Product'),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
