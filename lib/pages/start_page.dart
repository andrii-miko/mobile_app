import 'package:flutter/material.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      backgroundColor: const Color(0xFFEAEFF3),
      body: SingleChildScrollView(
        child: Center(
          child: Container(
            width: 390,
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 142),
                Padding(
                  padding: const EdgeInsets.only(left: 56),
                  child: Image.asset(
                    'assets/images/start.png',
                    width: 279,
                    height: 236.30,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 44),
                Padding(
                  padding: const EdgeInsets.only(left: 56),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Get tasks done',
                        style: TextStyle(
                          color: Color(0xFFF38765),
                          fontSize: 24,
                          fontFamily: 'Inria Sans',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 14), 
                      Text(
                        'Just a click away from\nyour planning your tasks',
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.50),
                          fontSize: 18,
                          fontFamily: 'Inria Sans',
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
                isMobile ? const SizedBox(height: 188) : const SizedBox(height: 191),
                Padding(
                  padding: const EdgeInsets.only(left: 247, bottom: 50),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                    child: const Text(
                      'Go',
                      style: TextStyle(
                        color: Color(0xFFF38765),
                        fontSize: 35,
                        fontFamily: 'Inria Sans',
                        fontWeight: FontWeight.w700,
                      ),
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