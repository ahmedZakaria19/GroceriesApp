import 'package:flutter/material.dart';
import 'package:groceries_app/product_detail_screen.dart';
import 'package:groceries_app/product_model.dart';
import 'package:groceries_app/widgets/app_button.dart';

class FavoruiteScreen extends StatelessWidget {
  const FavoruiteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 24),
            Text(
              "Favourite",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Divider(height: 30),
            Expanded(
              child: ListView.separated(
                itemBuilder: (context, i) =>
                    FavoruiteCard(item: allFavoruiteProducts[i]),
                separatorBuilder: (context, i) =>
                    Divider(indent: 20, endIndent: 20),
                itemCount: allFavoruiteProducts.length,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(15.0),
              child: AppButton(text: "Add All To Cart"),
            ),
          ],
        ),
      ),
    );
  }
}

class FavoruiteCard extends StatelessWidget {
  const FavoruiteCard({super.key, required this.item});
  final ProductModel item;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ProductDetailScreen(product: item),
        ),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        child: Row(
          children: [
            Image.asset(item.imagePath, width: 70, height: 70),
            SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(item.subTitle),
                ],
              ),
            ),
            Text(
              "\$${item.price}",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Icon(Icons.arrow_forward_ios),
          ],
        ),
      ),
    );
  }
}
