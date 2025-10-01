import 'package:flutter/material.dart';
import 'package:sih_final/screens/bank_link.dart';
import 'package:sih_final/screens/role_selection_screen.dart'; // Needed for UserRole enum

class RegistrationScreen extends StatefulWidget {
  final UserRole role;
  const RegistrationScreen({super.key, required this.role});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  // A GlobalKey to uniquely identify the Form widget and allow validation.
  final _formKey = GlobalKey<FormState>();

  // Controllers to manage the text being edited in the TextFormFields.
  final _nameController = TextEditingController();
  final _aadhaarController = TextEditingController();
  final _placeController = TextEditingController();
  String? _selectedState;

  // A comprehensive list of Indian States and Union Territories for the dropdown.
  final List<String> indianStates = [
    'Andhra Pradesh', 'Arunachal Pradesh', 'Assam', 'Bihar', 'Chhattisgarh',
    'Goa', 'Gujarat', 'Haryana', 'Himachal Pradesh', 'Jharkhand', 'Karnataka',
    'Kerala', 'Madhya Pradesh', 'Maharashtra', 'Manipur', 'Meghalaya', 'Mizoram',
    'Nagaland', 'Odisha', 'Punjab', 'Rajasthan', 'Sikkim', 'Tamil Nadu', 'Telangana',
    'Tripura', 'Uttar Pradesh', 'Uttarakhand', 'West Bengal', 'Andaman and Nicobar Islands',
    'Chandigarh', 'Dadra and Nagar Haveli and Daman and Diu', 'Delhi', 'Jammu and Kashmir',
    'Ladakh', 'Lakshadweep', 'Puducherry'
  ];

  @override
  void dispose() {
    // It's important to dispose of the controllers when the widget is removed
    // from the widget tree to free up resources.
    _nameController.dispose();
    _aadhaarController.dispose();
    _placeController.dispose();
    super.dispose();
  }

  // This function is called when the user presses the "Register" button.
  void _submitForm() {
    // Validate() returns true if the form is valid, or false otherwise.
    if (_formKey.currentState!.validate()) {
      // If the form is valid, navigate to the next screen in the workflow.
      Navigator.push(
        context,
        MaterialPageRoute(
          // THE FIX: Pass the 'role' from this widget to the next screen.
          builder: (context) => BankLinkingScreen(role: widget.role),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register as ${widget.role.name[0].toUpperCase()}${widget.role.name.substring(1)}'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const Text(
                'Create Your Account',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Please enter your details to get started.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Full Name'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your full name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _aadhaarController,
                decoration: const InputDecoration(labelText: 'Aadhaar Number'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.length != 12) {
                    return 'Aadhaar must be 12 digits';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _placeController,
                decoration: const InputDecoration(labelText: 'Place (City/Town/Village)'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your place';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedState,
                decoration: const InputDecoration(labelText: 'State'),
                hint: const Text('Select your state'),
                isExpanded: true,
                items: indianStates.map((String state) {
                  return DropdownMenuItem<String>(value: state, child: Text(state));
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    _selectedState = newValue;
                  });
                },
                validator: (value) => value == null ? 'Please select your state' : null,
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: _submitForm,
                child: const Text('Register and Proceed'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

