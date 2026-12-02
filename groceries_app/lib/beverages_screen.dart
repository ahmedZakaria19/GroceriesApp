import 'package:flutter/material.dart';
import 'package:groceries_app/product_model.dart';

import 'widgets/app_product_card.dart';

class BeveragesScreen extends StatelessWidget {
  const BeveragesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Beverages",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [Icon(Icons.menu), SizedBox(width: 25)],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 30),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 15,
            crossAxisSpacing: 15,
            mainAxisExtent: 250,
          ),
          itemBuilder: (context, index) {
            return ProductCard(product: allBeveragesProducts[index]);
          },
          itemCount: allBeveragesProducts.length,
        ),
      ),
    );
  }
}
