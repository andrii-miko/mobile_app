import 'package:flutter/material.dart';
import '../components/text_field.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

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
                Image.asset('assets/images/start.png', width: 279, height: 284),
                const SizedBox(height: 12),
                const Text(
                  'Let’s get started!',
                  style: TextStyle(color: Color(0xFFF38765), fontSize: 30, fontFamily: 'Inria Sans', fontWeight: FontWeight.w400),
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
                    ],
                  ),
                ),

                const SizedBox(height: 39),
                Container(
                  width: 144, height: 58,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD9D9D9).withOpacity(0.68),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Text(
                    'Sign Up', 
                    style: TextStyle(
                      color: Color(0xFFF38765), 
                      fontSize: 18
                    )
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