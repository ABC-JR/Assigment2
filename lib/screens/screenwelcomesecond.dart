import 'package:flutter/material.dart';
import 'package:mindyour/widget/makebutton.dart';

class ScreenSecondwelcome extends StatelessWidget {
  const ScreenSecondwelcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const SizedBox(height: 60),
          // Illustration
          Image.asset(
            'assets/somepeople.png',
            height: 250,
          ),

          const SizedBox(height: 20),

          // White rounded container
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    spreadRadius: 2,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Welcome To MyCourses',
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      height: 1.4,
                      color: Color.fromRGBO(9, 39, 36, 1),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Enjoy the various best courses we have, choose the category according to your wishes.',
                    style: TextStyle(
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      height: 1.5,
                      color: Color.fromRGBO(9, 39, 36, 1),
                    ),
                    textAlign: TextAlign.center,
                  ),
                

                  // Yellow button
                 MakeButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/createpage');
                  },
                  text: "God bless to you",
                ),

             

                  // Link
                  const Text(
                    "Already Have an Account",
                    style: TextStyle(
                      color: Color.fromRGBO(242, 201, 76, 1),
                      fontFamily: "Poppins",
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
