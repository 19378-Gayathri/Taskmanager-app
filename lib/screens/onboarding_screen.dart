import 'package:flutter/material.dart';

import 'login_screen.dart';

class OnboardingScreen
    extends StatelessWidget {
  const OnboardingScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding:
              const EdgeInsets.all(24),

          child: Column(
            children: [
              const Spacer(),

              const Icon(
                Icons.task_alt,
                size: 150,
                color: Color(0xff4A90E2),
              ),

              const SizedBox(
                height: 30,
              ),

              const Text(
                "Manage Your Tasks Easily",

                textAlign:
                    TextAlign.center,

                style: TextStyle(
                  fontSize: 32,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(
                "Stay organized and productive with Tide Task Manager.",

                textAlign:
                    TextAlign.center,
              ),

              const Spacer(),

              SizedBox(
                width:
                    double.infinity,

                height: 60,

                child:
                    ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,

                      MaterialPageRoute(
                        builder:
                            (_) =>
                                const LoginScreen(),
                      ),
                    );
                  },

                  child:
                      const Text(
                    "Get Started",
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}