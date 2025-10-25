import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Onboardingscreen extends StatelessWidget {
  const Onboardingscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue,
      body: Center(
        child: Column(
          children: [
            Text("Onboarding-Screen"),
            const SizedBox(height: 20.5),
            OutlinedButton(
              onPressed: () {
                context.pushNamed('login');
              },
              child: Text('Skip'),
            ),
          ],
        ),
      ),
    );
  }
}
