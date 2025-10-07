import 'package:flutter/material.dart';
import 'package:medify_provid/views/widgets/common/Social_Button.dart';
import 'package:medify_provid/views/widgets/common/Text_Field_for_auth.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    TextEditingController emailController= TextEditingController();
    TextEditingController passwordController= TextEditingController();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 🖼 Header Image
              Container(
                width: screenWidth * 0.7,
                constraints: const BoxConstraints(
                  maxWidth: 274,
                  maxHeight: 96.8,
                ),
                child: Image.asset(
                  'assets/Header.png', // replace with your image
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 40),

              //Email Field
              customTextField(
                labelText: 'Email',
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icon(Icons.email_outlined, color: Colors.grey),
              ),
              const SizedBox(height: 16),

              //Password Field
              customTextField(
                labelText: 'Password',
                controller: passwordController,
                obscureText: true,
                prefixIcon: Icon(Icons.lock_outline, color: Colors.grey),
              ),
              const SizedBox(height: 10),

              // ❓ Forgot Password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Forgot your password?',
                    style: TextStyle(
                      color: Color(0xFF2E7D76),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2E7D76),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    'Sign in',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // ➕ Create Account Button
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.black12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {},
                  child: const Text(
                    'Create new account',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
                  ),
                ),
              ),
              SizedBox(
                height: 56.95,
              ),
              Text(
                'Or continue with',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  socialButton(
                    icon: Icons.g_mobiledata,
                    color: Color(0xFF4285F4),
                    onTap: () => print('Google clicked'),
                  ),
                  SizedBox(width: 16),
                  socialButton(
                    icon: Icons.facebook,
                    color: Color(0xFF1877F2),
                    onTap: () => print('Facebook clicked'),
                  ),
                  SizedBox(width: 16),
                  socialButton(
                    icon: Icons.apple,
                    color: Colors.black,
                    onTap: () => print('Apple clicked'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
