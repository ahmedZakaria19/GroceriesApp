import 'package:flutter/material.dart';
import 'package:groceries_app/checkout_model.dart';
import 'package:groceries_app/order_accepted_screen.dart';
import 'package:groceries_app/product_model.dart';
import 'package:groceries_app/widgets/app_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 24),
            Text(
              "My Cart",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            Divider(height: 30),

            Expanded(
              child: ListView.separated(
                itemBuilder: (BuildContext context, int index) {
                  return ProductCart(product: allCartProducts[index]);
                },
                separatorBuilder: (BuildContext context, int index) =>
                    Divider(indent: 20, endIndent: 20),
                itemCount: allCartProducts.length,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: AppButton(
                text: "Go to Checkout",
                function: () => showModalBottomSheet(
                  isScrollControlled: true,
                  context: context,
                  builder: (context) => Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                "Checkout",
                                style: TextStyle(fontSize: 24),
                              ),
                            ),
                            IconButton(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Icons.close),
                            ),
                          ],
                        ),
                        Divider(height: 20, thickness: 0.3),
                        SizedBox(
                          height: 200,
                          child: ListView.separated(
                            itemBuilder: (context, i) =>
                                CheckoutRow(content: checkoutRows[i]),
                            separatorBuilder: (context, i) =>
                                Divider(height: 20, thickness: 0.3),
                            itemCount: checkoutRows.length,
                          ),
                        ),
                        Text("By placing an order you agree to our"),
                        Row(
                          children: [
                            Text(
                              "Terms",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(" And "),
                            Text(
                              "Conditions",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        AppButton(text: 'Place Order',function: () => Navigator.push(context, MaterialPageRoute(builder: (context)=>OrderAcceptedScreen())),),
                      ],
                    ),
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

class CheckoutRow extends StatelessWidget {
  const CheckoutRow({super.key, required this.content});
  final CheckoutModel content;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            content.title,
            style: TextStyle(fontSize: 18, color: Color(0xFF7C7C7C)),
          ),
        ),
        content.optionText,
        SizedBox(width: 10),
        Icon(Icons.arrow_forward_ios),
      ],
    );
  }
}

class ProductCart extends StatelessWidget {
  final ProductModel product;
  const ProductCart({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
      child: Row(
        children: [
          Image.asset(product.imagePath, width: 70, height: 70),
          SizedBox(width: 30),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        product.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    Icon(Icons.close, color: Color(0xFFB3B3B3)),
                  ],
                ),
                SizedBox(height: 5),
                Text(
                  product.subTitle,
                  style: TextStyle(color: Color(0xFF7C7C7C)),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFFF0F0F0)),
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: Icon(Icons.remove, color: Color(0xFFB3B3B3)),
                    ),
                    SizedBox(width: 15),
                    Text(
                      "${product.count}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 15),

                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFFF0F0F0)),
                        borderRadius: BorderRadius.circular(17),
                      ),
                      child: Icon(Icons.add, color: Color(0xFF53B175)),
                    ),
                    Spacer(),
                    Text(
                      "\$${product.price}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
