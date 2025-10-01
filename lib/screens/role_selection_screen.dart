import 'package:flutter/material.dart';
import 'package:sih_final/screens/login.dart';

// Enum to define the user roles, making the code safer and more readable.
enum UserRole { farmer, retailer, transporter }

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen> {
  // This state variable holds the currently selected role. It's null initially.
  UserRole? _selectedRole;

  // This function updates the state when a role card is tapped.
  void _selectRole(UserRole role) {
    setState(() {
      _selectedRole = role;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Welcome to KisaanTrust',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Please select your role to begin.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.grey),
                ),
                const SizedBox(height: 48),

                // Reusable cards for each role
                RoleSelectionCard(
                  icon: Icons.eco_outlined,
                  title: 'Farmer',
                  isSelected: _selectedRole == UserRole.farmer,
                  onTap: () => _selectRole(UserRole.farmer),
                ),
                const SizedBox(height: 16.0),
                RoleSelectionCard(
                  icon: Icons.store_outlined,
                  title: 'Retailer',
                  isSelected: _selectedRole == UserRole.retailer,
                  onTap: () => _selectRole(UserRole.retailer),
                ),
                const SizedBox(height: 16.0),
                RoleSelectionCard(
                  icon: Icons.local_shipping_outlined,
                  title: 'Transporter',
                  isSelected: _selectedRole == UserRole.transporter,
                  onTap: () => _selectRole(UserRole.transporter),
                ),
                const SizedBox(height: 48.0),

                // The "Continue" button
                ElevatedButton(
                  // The button is disabled (`onPressed` is null) if no role is selected.
                  onPressed: _selectedRole == null
                      ? null
                      : () {
                          // For the farmer workflow, we navigate to the LoginScreen.
                          if (_selectedRole == UserRole.farmer) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(role: _selectedRole!),
                              ),
                            );
                          } else {
                            // For other roles, we show a temporary message.
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('This user flow is currently under development.')),
                            );
                          }
                        },
                  style: ElevatedButton.styleFrom(
                    // Visually indicates that the button is disabled.
                    disabledBackgroundColor: Colors.grey[300],
                  ),
                  child: const Text('Continue'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A reusable widget to display a selectable card for each user role.
/// This keeps the main build method clean and avoids code repetition.
class RoleSelectionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const RoleSelectionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: isSelected ? Colors.green.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: isSelected ? Colors.green : Colors.grey[300]!,
            width: 2.0,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 32.0,
              color: isSelected ? Colors.green : Colors.grey[600],
            ),
            const SizedBox(width: 16.0),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18.0,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(), // Pushes the check icon to the far right
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: Colors.green,
              ),
          ],
        ),
      ),
    );
  }
}

