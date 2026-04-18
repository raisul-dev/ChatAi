import 'package:ai_chat/ui/login_signup/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
              child: Image.asset('assets/bg.png',fit: BoxFit.fitWidth,)),
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.1),
                    Colors.black.withOpacity(0.8),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(child:
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 40.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 const Text(
                   "The Future of Chat is Here With AI Technology",
                   style: TextStyle(
                     color: Colors.white,
                     fontSize: 28,
                     fontWeight: FontWeight.bold,
                     letterSpacing: 0.5,
                   ),
                 ),
                 const SizedBox(height: 15),
                 Text(
                   "The future of chat is here with AI technology implies that the integration of AI into chat technology is already happening and that it's an exciting development for the way we communicate.",
                   style: TextStyle(
                     color: Colors.white.withOpacity(0.7),
                     fontSize: 14,
                     height: 1.5,
                   ),
                 ),
                 const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginScreen()),);},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE52121), // Red color from image
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "Get Started",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),),
               ],
            ),
          ))
        ],
      ),
    );
  }
}
