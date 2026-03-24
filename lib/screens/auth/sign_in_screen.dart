import 'package:flutter/material.dart';
import '../../widgets/auth/auth_divider_text.dart';
import '../../widgets/auth/auth_input_field.dart';
import '../../widgets/auth/auth_logo.dart';
import '../../widgets/auth/auth_primary_button.dart';
import '../../widgets/auth/auth_social_button.dart';
import 'sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool _hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
          child: Column(
            children: [
              const SizedBox(height: 90),
              const Center(child: AuthLogo()),
              const SizedBox(height: 60),
              const AuthInputField(
                hintText: 'Email',
              ),
              const SizedBox(height: 14),
              AuthInputField(
                hintText: 'Password',
                obscureText: _hidePassword,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _hidePassword = !_hidePassword;
                    });
                  },
                  icon: Icon(
                    _hidePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    color: const Color(0xFFBEBEC2),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: Color(0xFF0C8A8A),
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              AuthPrimaryButton(
                text: 'Sign In',
                onPressed: () {},
              ),
              const SizedBox(height: 28),
              const AuthDividerText(text: 'or'),
              const SizedBox(height: 28),
              AuthSocialButton(
                text: 'Continue with Google',
                onPressed: () {},
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Don’t have an account?',
                    style: TextStyle(
                      color: Color(0xFF8F8F95),
                      fontSize: 15,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SignUpScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      ' Sign Up',
                      style: TextStyle(
                        color: Color(0xFF0C8A8A),
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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