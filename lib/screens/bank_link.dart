import 'package:flutter/material.dart';
import 'package:sih_final/screens/harvest.dart';
import 'package:sih_final/screens/retailer_dash.dart';
import 'package:sih_final/screens/role_selection_screen.dart';

class BankLinkingScreen extends StatelessWidget {

  final UserRole role;
  const BankLinkingScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Link Bank Account'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.account_balance_wallet, size: 80, color: Colors.green),
              const SizedBox(height: 24),
              const Text(
                'Link Your Account',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Securely connect your bank account to proceed with settlements.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                icon: const Icon(Icons.link),
                label: const Text('Link with Bank'),
                onPressed: () {
                  if (role == UserRole.farmer || role == UserRole.transporter) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const HarvestUploadScreen()),
                      (route) => false,
                    );
                  } else {
                    // It correctly navigates to the retailer products screen.
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => const RetailerProductsScreen()),
                      (route) => false,
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

