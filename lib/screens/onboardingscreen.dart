import 'package:flutter/material.dart';
import 'package:studentadminapp/screens/login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [

          // Top Image (Half Screen)
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.45,
            width: double.infinity,
            child: Image.asset(
              "asset/Rectangle 1.png", // Replace with your Figma image
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 30),

          // Title
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              "Find your best\ncomfortable hotel.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                height: 1.3,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),

          const SizedBox(height: 15),

          // Subtitle
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 35),
            child: Text(
              "Express Your Creativity With Using Our Appa Using Our Primitive",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: Colors.black54,
              ),
            ),
          ),

          const SizedBox(height: 40),

          // Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0A84FF), // Figma blue
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LoginScreen(),
                    ),
                  );
                },
                child: const Text(
                  "Access Marketplace",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 30),

        ],
      ),
    );
  }
}
