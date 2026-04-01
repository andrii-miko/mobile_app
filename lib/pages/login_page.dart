import 'package:flutter/gestures.dart'; 
import 'package:flutter/material.dart';
import '../components/text_field.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAEFF3),
      body: SingleChildScrollView(
        child: Center(
          child: SizedBox(
            width: 390,
            child: Column(
              children: [
                const SizedBox(height: 35),
                Image.asset('assets/images/start.png', width: 279, height: 236),
                const SizedBox(height: 12),
                const Text(
                  'Welcome back!',
                  style: TextStyle(
                    color: Color(0xFFF38765), 
                    fontSize: 30, 
                    fontFamily: 'Inria Sans', 
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 30),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 63),
                  child: Column(
                    children: [
                      const CustomTextField(labelText: "Email address"),
                      const SizedBox(height: 25),
                      const CustomTextField(
                        labelText: "Password",
                        isObscure: true,
                      ),
                      
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 19),
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              fontSize: 14,
                              fontFamily: 'Inria Sans',
                              fontWeight: FontWeight.bold,
                            ),
                            children: [
                              const TextSpan(
                                text: "Don’t have an account? ",
                                style: TextStyle(color: Color(0xFFC3D3D3)),
                              ),
                              TextSpan(
                                text: "Sign Up",
                                style: const TextStyle(color: Color(0xFFF48866)),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.pushNamed(context, '/register');
                                  },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 21), 
                
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacementNamed(context, '/tasks');
                  },
                  child: Container(
                    width: 144, 
                    height: 58,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD9D9D9).withOpacity(0.68),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: const Text(
                      'Login', 
                      style: TextStyle(
                        color: Color(0xFFF38765), 
                        fontSize: 18, 
                        fontFamily: 'Inria Sans', 
                        fontWeight: FontWeight.w400,
                      )
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}