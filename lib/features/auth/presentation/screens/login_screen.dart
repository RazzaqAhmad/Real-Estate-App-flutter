import 'package:flutter/material.dart';
import 'package:real_estate_app/features/auth/presentation/screens/signup_screen.dart';
import 'package:real_estate_app/features/discovery/presentation/screens/home_screen.dart';
import 'package:real_estate_app/features/widgets/my_elevatedbutton.dart';
import 'package:real_estate_app/features/widgets/my_textbutton.dart';
import 'package:real_estate_app/features/widgets/my_textinputfield.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool _rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),
                const Text(
                  "Welcome Back",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Sign in to continue your property search",
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
                ),
                const SizedBox(height: 40),
                MyTextInputField(
                  label: "Email",
                  hint: "your@email.com",
                  isPassword: false,
                  controller: _emailController,
                  prefixIcon: const Icon(Icons.email_outlined),
                  validator: (value) => (value == null || !value.contains('@'))
                      ? 'Enter a valid email'
                      : null,
                ),
                const SizedBox(height: 20),

                MyTextInputField(
                  label: "Password",
                  hint: "Enter your password",
                  isPassword: true,
                  controller: _passwordController,
                  prefixIcon: const Icon(Icons.lock_outline),
                  validator: (value) => (value == null || value.length < 6)
                      ? 'Password must be 6+ characters'
                      : null,
                ),
                const SizedBox(height: 10),

                Row(
                  children: [
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: Checkbox(
                        value: _rememberMe,
                        activeColor: const Color(0xFF2D68FF),
                        onChanged: (value) =>
                            setState(() => _rememberMe = value!),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text("Remember Me"),
                    const Spacer(),
                    MyTextButton(text: "Forgot?", onTap: () {}),
                  ],
                ),
                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: MyElevatedButton(
                    text: "Sign In",
                    onTap: () {
                      if (_formKey.currentState!.validate()) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const UserDashBoardScreen(),
                          ),
                        );
                      }
                    },
                    backgroundColor: const Color(0xFF2D68FF),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 50,
                    borderRadius: 12,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        offset: const Offset(0, 2),
                        blurRadius: 6,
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
                    MyTextButton(
                      text: "Sign Up",
                      fontWeight: FontWeight.bold,
                      textColor: const Color(0xFF2D68FF),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SignUpScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Divider "Or" - Fixed for Row/Expanded
                const Row(
                  children: [
                    Expanded(child: Divider(thickness: 1)),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "or",
                        style: TextStyle(
                          color: Color.fromARGB(255, 20, 20, 20),
                        ),
                      ),
                    ),
                    Expanded(child: Divider(thickness: 1)),
                  ],
                ),

                const SizedBox(height: 30),

                // Social Login
                OutlinedButton.icon(
                  onPressed: () {
                    /* Handle Google Login */
                  },
                  icon: const Icon(Icons.g_mobiledata_rounded, size: 30),
                  label: const Text(
                    "Continue with Google",
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 56),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
