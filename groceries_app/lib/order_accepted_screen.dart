import 'package:flutter/material.dart';
import 'package:groceries_app/bottom_nav_bar_screen.dart';
import 'package:groceries_app/widgets/app_button.dart';

class OrderAcceptedScreen extends StatelessWidget {
  const OrderAcceptedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset("assets/common/accept.png"),
              SizedBox(height: 60),
              Text(
                "Your Order has been\naccepted",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 20),

              Text(
                "Your items has been placed and is on \nit’s way to being processed",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Color(0xFF7C7C7C)),
              ),
              Spacer(),
              AppButton(text: 'Track Order'),
              SizedBox(height: 25),

              InkWell(
                onTap: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => BottomNavBarScreen()),
                  (e) => false,
                ),
                child: Text(
                  "Back to home",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight(600)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
