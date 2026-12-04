import 'package:flutter/material.dart';
import '../main.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  final String studentEmail;
  final double currentAllowance;

  const ProfileScreen({
    super.key,
    required this.studentEmail,
    required this.currentAllowance,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _allowanceController;

  @override
  void initState() {
    super.initState();
    _allowanceController = TextEditingController(
      text: widget.currentAllowance.toStringAsFixed(0),
    );
  }

  // Validates and returns the updated allowance to the Dashboard
  void _updateAllowance() {
    if (!_formKey.currentState!.validate()) return;

    final newAllowance = double.parse(_allowanceController.text.trim());
    Navigator.pop(context, newAllowance);
  }

  // Logs out and clears navigation history back to LoginScreen
  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  void dispose() {
    _allowanceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NTCBudgetApp.paperWhite,
      appBar: AppBar(title: const Text('Student Profile')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Profile icon — paper circle with forest green fill
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: NTCBudgetApp.inkForestGreen,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.school, size: 40, color: Colors.white),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.studentEmail,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: NTCBudgetApp.inkForestGreen,
                    ),
                  ),
                  const Text(
                    'National Teachers College',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Update Allowance Input — lined paper field
                  TextFormField(
                    controller: _allowanceController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Weekly Allowance Budget (₱)',
                      prefixText: '₱ ',
                      border: const OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    validator: (value) {
                      final parsed = double.tryParse(value?.trim() ?? '');
                      if (parsed == null || parsed <= 0) {
                        return 'Enter a valid allowance greater than 0';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  ElevatedButton(
                    onPressed: _updateAllowance,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: NTCBudgetApp.inkBurntOrange,
                      foregroundColor: NTCBudgetApp.paperWhite,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Update Allowance',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  OutlinedButton.icon(
                    onPressed: _logout,
                    icon: const Icon(Icons.logout, color: NTCBudgetApp.inkCharcoal),
                    label: const Text(
                      'Sign Out',
                      style: TextStyle(color: NTCBudgetApp.inkCharcoal),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: NTCBudgetApp.inkCharcoal, width: 1),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}