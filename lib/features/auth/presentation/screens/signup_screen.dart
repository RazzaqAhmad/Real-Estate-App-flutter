import 'package:flutter/material.dart';
import 'package:real_estate_app/features/crm/presentation/screens/agent_dashboard.dart';
import 'package:real_estate_app/features/discovery/presentation/screens/home_screen.dart';
import 'package:real_estate_app/features/widgets/my_elevatedbutton.dart';
import 'package:real_estate_app/features/widgets/my_outlinedbutton.dart';
import 'package:real_estate_app/features/widgets/my_textinputfield.dart';

// --- 4. SIGN UP SCREEN ---
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _fullnameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String userRole = "Buyer"; // State for the Buyer/Agent toggle
  bool _agreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Create Account",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            const Text(
              "Join thousands finding their dream homes",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 30),
            Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  MyTextInputField(
                    controller: _fullnameController,
                    label: "Full Name",
                    hint: "John Doe",
                    prefixIcon: const Icon(Icons.person_outline),
                    validator: (value) =>
                        (value == null || value.trim().isEmpty)
                        ? 'Full name is required'
                        : null,
                  ),

                  MyTextInputField(
                    controller: _emailController,
                    label: "Email",
                    hint: "your@email.com",
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(Icons.email_outlined),
                    validator: (value) =>
                        (value == null || !value.contains('@'))
                        ? 'Enter a valid email'
                        : null,
                  ),

                  MyTextInputField(
                    controller: _phoneController,
                    label: "Phone Number",
                    hint: "+1 (555) 000-0000",
                    keyboardType: TextInputType.phone,
                    prefixIcon: const Icon(Icons.phone_outlined),
                    validator: (value) => (value == null || value.length < 10)
                        ? 'Enter a valid phone number'
                        : null,
                  ),

                  MyTextInputField(
                    controller: _passwordController,
                    label: "Password",
                    hint: "********",
                    isPassword: true,
                    prefixIcon: const Icon(Icons.lock_outline),
                    validator: (value) => (value == null || value.length < 6)
                        ? 'Password must be 6+ characters'
                        : null,
                  ),

                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: const Text(
                      "I am a...",
                      textAlign: TextAlign.start,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: MyOutlinedButton(
                          text: "Buyer",
                          isSelected: userRole == "Buyer",
                          onTap: () {
                            setState(() {
                              userRole = "Buyer";
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: MyOutlinedButton(
                          text: "Agent",
                          isSelected: userRole == "Agent",
                          onTap: () {
                            setState(() {
                              userRole = "Agent";
                            });
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Checkbox(
                        value: _agreed,
                        onChanged: (v) => setState(() => _agreed = v!),
                      ),
                      const Expanded(
                        child: Text(
                          "I agree to the Terms of Service and Privacy Policy",
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  MyElevatedButton(
                    text: "Sign Up",
                    backgroundColor: const Color(0xFF2563EB),
                    height: 45,
                    width: double.infinity,
                    onTap: () {
                      final isValid =
                          _formKey.currentState?.validate() ?? false;

                      if (isValid) {
                        if (!_agreed) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('You must agree to the terms'),
                            ),
                          );
                          return;
                        }
                        if (userRole == "Agent") {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const AgentDashboardScreen(),
                            ),
                          );
                        } else {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const UserDashBoardScreen(),
                            ),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Don't have an account?",
                  style: TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 20, 20, 20),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignUpScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Sign Up",
                    style: TextStyle(
                      color: Color(0xFF2D68FF),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
