import 'package:flutter/material.dart';

class AboutApp extends StatelessWidget {
  const AboutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAEFF3),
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
                    child: const Icon(
                      Icons.arrow_back,
                      size: 30,
                      color: Colors.black,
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

          Container(
            height: 72,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  top: 6,
                  left: MediaQuery.of(context).size.width / 2 - 26,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: Color(0xFF1996E4),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(0, 4),
                        )
                      ],
                    ),
                    child: const Icon(Icons.add, color: Colors.white, size: 35),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}