import 'package:flutter/material.dart';
import '../components/bottom_navigation.dart'; 

class AboutApp extends StatelessWidget {
  const AboutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAEFF3),
      bottomNavigationBar: const CustomBottomBar(),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 140,
            decoration: const BoxDecoration(
              color: Color(0xFF1996E4),
            ),
            child: SafeArea(
              child: Stack(
                children: [
                  Positioned(
                    left: 20,
                    top: 20,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/tasks');
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        size: 30,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 28,
                    top: 82,
                    child: const Text(
                      'About app',
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 24,
                        fontFamily: 'Inria Sans',
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 20,
                    top: 53,
                    child: Icon(
                      Icons.help_outline,
                      color: Colors.black.withOpacity(0.61),
                      size: 45,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 27, vertical: 40),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(34),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x3FE2CCC3),
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'ABOUT US',
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 36,
                        fontFamily: 'Inria Sans',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Text(
                      'Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment Schedule dentist appointment',
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        color: Color(0x9B000000), 
                        fontSize: 20,
                        fontFamily: 'Inria Sans',
                        fontWeight: FontWeight.w400,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}