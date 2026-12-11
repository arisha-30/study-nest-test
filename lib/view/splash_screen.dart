import 'package:booknest_exam/view/login_screen.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Get.off(() => LoginScreen());
      }
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body:  SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(100),
            child: Column(
              children: [
                Container(
                    height: 90,
                    width: 90,
                    decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/booknest_logo.png'),
            fit: BoxFit.cover,
            
            
          ),
        ),
           ),
                Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: SizedBox(
                      width: 360,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                        
                
                          const SizedBox(height: 18),
                
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Book',
                                style: TextStyle(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                  height: 1,
                                ),
                              ),
                              Text(
                                'Nest',
                                style: TextStyle(
                                  fontSize: 48,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.purple,
                                  height: 1,
                                ),
                              ),
                            ],
                          ),
                
                          const SizedBox(height: 5),
                
                          const Text(
                            'Discover Your Next Read',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              height: 1.18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                
                          const SizedBox(height: 18),
                
                          const SizedBox(height: 20),
                          const CircularProgressIndicator(color: Colors.purple, ),
                
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          
        ),
      ),
    );
  }
}