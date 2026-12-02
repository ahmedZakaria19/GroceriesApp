import 'package:flutter/material.dart';
import 'package:groceries_app/login_screen.dart';
import 'package:groceries_app/widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: AssetImage('assets/common/welcome.png'),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Image.asset("assets/common/white_carrot.png"),
              SizedBox(height: 30),
              Text(
                "Welcome \nto our store",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 48, color: Colors.white),
              ),
              SizedBox(height: 9),
              Text(
                "Get your groceries in as fast as one hour",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              SizedBox(height: 40),
              AppButton(
                text: 'Get Started',
                function: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                ),
              ),
              SizedBox(height: 70),
            ],
          ),
        ),
      ),
    );
  }
}
