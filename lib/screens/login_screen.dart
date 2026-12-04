import 'package:flutter/material.dart';
import '../main.dart';
import 'dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  // Strict check ensuring ONLY @ntc.edu.ph emails are accepted
  bool _isValidNtcEmail(String input) {
    final email = input.trim().toLowerCase();
    final ntcRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@ntc\.edu\.ph$');
    return ntcRegex.hasMatch(email);
  }

  void _handleLogin() {
    // 1. Trigger form field validators
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final email = _emailController.text.trim().toLowerCase();
    final password = _passwordController.text;

    // 2. Hard block against any non-NTC email domain
    if (!_isValidNtcEmail(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Invalid domain. You must use an @ntc.edu.ph email address.',
          ),
          backgroundColor: NTCBudgetApp.inkCharcoal,
        ),
      );
      return;
    }

    // 3. Require at least 6 characters for password
    if (password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(
            'Invalid credentials. Password must be at least 6 characters.',
          ),
          backgroundColor: NTCBudgetApp.inkCharcoal,
        ),
      );
      return;
    }

    // Navigate to Dashboard and replace Login screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => DashboardScreen(studentEmail: email),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NTCBudgetApp.paperWhite,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // NTC-themed emblem icon (hand-drawn style circle)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: NTCBudgetApp.inkForestGreen,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.account_balance_wallet,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'NTC Budget Tracker',
                    style: TextStyle(
                                            fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: NTCBudgetApp.inkCharcoal,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Sign in with your NTC student account',
                    style: TextStyle(
                                            color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Student Email Field (Strictly @ntc.edu.ph) — lined paper style
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: const InputDecoration(
                      labelText: 'NTC Student Email',
                      hintText: 'student@ntc.edu.ph',
                      prefixIcon: Icon(Icons.email_outlined),
                      border: OutlineInputBorder(),
                      hintStyle: TextStyle(
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your NTC student email';
                      }
                      final trimmed = value.trim().toLowerCase();
                      if (!trimmed.contains('@')) {
                        return 'Enter a valid email address';
                      }
                      if (!trimmed.endsWith('@ntc.edu.ph')) {
                        return 'Only @ntc.edu.ph emails are accepted';
                      }
                      if (!_isValidNtcEmail(trimmed)) {
                        return 'Enter a valid @ntc.edu.ph email address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  // Password Input Field with Visibility Toggle
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),

                  // Sign In Button — styled as a sticky note (tilted slightly)
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: NTCBudgetApp.inkBurntOrange,
                        foregroundColor: NTCBudgetApp.paperWhite,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        'Sign In',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                                                  ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Requires a valid @ntc.edu.ph email & 6+ char password',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF6B7280),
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
