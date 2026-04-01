import 'package:flutter/material.dart';

class AddTaskPage extends StatelessWidget {
  const AddTaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAEFF3),
      body: Stack(
        children: [
          Column(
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
                        left: 28,
                        top: 82,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, '/tasks');
                          },
                          child: Text(
                            'My tasks',
                            style: TextStyle(
                              color: Colors.black.withOpacity(0.61),
                              fontSize: 24,
                              fontFamily: 'Inria Sans',
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 20,
                        top: 53,
                        child: IconButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/about');
                          },
                          icon: Icon(
                            Icons.help_outline,
                            color: Colors.black.withOpacity(0.61),
                            size: 45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  child: Column(
                    children: [
                      const SizedBox(height: 37),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: ShapeDecoration(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(34),
                          ),
                          shadows: const [
                            BoxShadow(
                              color: Color(0x3FE2CCC3),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            )
                          ],
                        ),
                        child: Column(
                          children: [
                            _buildInputFieldInside(label: 'Title', height: 34),
                            const SizedBox(height: 15),
                            
                            _buildInputFieldInside(label: 'Description', height: 280),
                            const SizedBox(height: 20),

                            Container(
                              width: double.infinity,
                              height: 40,
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                border: Border.all(color: const Color(0xFF060606), width: 2),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.calendar_month, size: 24, color: Color(0xFF060606)),
                                  SizedBox(width: 8),
                                  Text(
                                    'Select Date',
                                    style: TextStyle(
                                      color: Color(0xFF060606),
                                      fontSize: 16,
                                      fontFamily: 'Inria Sans',
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  Spacer(),
                                  Icon(Icons.keyboard_arrow_down, size: 22, color: Color(0xFF060606)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      const SizedBox(height: 33), 

                      GestureDetector(
                        // onTap: () {
                        //   Navigator.pop(context);
                        // },
                        child: Container(
                          width: double.infinity,
                          height: 34,
                          decoration: BoxDecoration(
                            color: const Color(0xFF1996E4),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Text(
                              'ADD TO DO',
                              style: TextStyle(
                                color: Color(0xFF060606),
                                fontSize: 16,
                                fontFamily: 'Inria Sans',
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 119),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputFieldInside({required String label, required double height}) {
    return Container(
      width: double.infinity,
      height: height,
      padding: const EdgeInsets.only(left: 12, top: 4),
      alignment: Alignment.topLeft, 
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF060606), width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF060606),
          fontSize: 16,
          fontFamily: 'Inria Sans',
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}