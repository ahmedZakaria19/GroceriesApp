import 'package:flutter/material.dart';

class CheckoutModel {
  String title;
  Widget optionText;
  CheckoutModel({required this.title, required this.optionText});
}

List<CheckoutModel> checkoutRows = [
  CheckoutModel(
    title: "Delivery",
    optionText: Text(
      "Select Method",
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),
  CheckoutModel(title: "Pamyent", optionText: Icon(Icons.add_card, size: 30)),
  CheckoutModel(
    title: "Promo Code",
    optionText: Text(
      "Pick discount",
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),
  CheckoutModel(
    title: "Total Cost",
    optionText: Text(
      "\$13.97",
      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),
];
