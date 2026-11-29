import 'package:flutter/material.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Column(
              children: [
                AccountHeader(),
                Divider(),

                AccountRow(
                  text: "Orders",
                  iconData: Icons.shopping_bag_outlined,
                ),
                Divider(),

                AccountRow(text: "My Details", iconData: Icons.list_alt),
                Divider(),

                AccountRow(
                  text: "Delivery Address",
                  iconData: Icons.location_on_outlined,
                ),
                Divider(),

                AccountRow(text: "Payment Methods", iconData: Icons.add_card),
                Divider(),

                AccountRow(text: "Promo Code", iconData: Icons.sell_outlined),
                Divider(),

                AccountRow(
                  text: "Notifications",
                  iconData: Icons.notifications_active_outlined,
                ),
                Divider(),

                AccountRow(text: "Help", iconData: Icons.help_outline),
                Divider(),

                AccountRow(text: "About", iconData: Icons.info_outline),
                Divider(),

                AccountButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AccountHeader extends StatelessWidget {
  const AccountHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: AssetImage('assets/account/profile.png'),
            radius: 30,
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        "Ahmed Zakaria",
                        style: TextStyle(
                          overflow: TextOverflow.ellipsis,
                          fontSize: 20,
                          color: Color(0xFF181725),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.edit, color: Color(0xFF53B175), size: 15),
                  ],
                ),
                Text(
                  "ahmed.m.zakaria111@gmail.com",
                  style: TextStyle(overflow: TextOverflow.ellipsis),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AccountButton extends StatelessWidget {
  const AccountButton({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 25, vertical: 26),
        decoration: BoxDecoration(
          color: Color(0xFFF2F3F2),
          borderRadius: BorderRadius.circular(19),
        ),
        child: Row(
          children: [
            Icon(Icons.logout, color: Color(0xFF53B175)),
            // SizedBox(width: 100),
            Expanded(
              child: Center(
                child: Text(
                  "Logout",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight(600),
                    color: Color(0xFF53B175),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AccountRow extends StatelessWidget {
  const AccountRow({super.key, required this.text, required this.iconData});
  final String text;
  final IconData iconData;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(iconData),
          SizedBox(width: 20),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF181725),
                fontWeight: FontWeight(600),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 16),
        ],
      ),
    );
  }
}
