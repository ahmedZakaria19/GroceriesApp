import 'package:flutter/material.dart';
import 'package:groceries_app/product_model.dart';
import 'package:groceries_app/widgets/app_button.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key, required this.product});
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Color(0xFFF2F3F2),
                  borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(25),
                    bottomLeft: Radius.circular(25),
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 30),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: Icon(Icons.arrow_back_ios),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: Icon(Icons.ios_share),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30),

                    Image.asset(
                      product.imagePath,
                      fit: BoxFit.contain,
                      width: 300,
                      height: 120,
                    ),
                    SizedBox(height: 50),
                  ],
                ),
              ),
              SizedBox(height: 30),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            product.title,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                        Icon(Icons.favorite_border),
                      ],
                    ),

                    SizedBox(height: 10),

                    Text(
                      product.subTitle,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF7C7C7C),
                      ),
                    ),

                    SizedBox(height: 30),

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
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),
                    Divider(),
                    SizedBox(height: 15),

                    Text(
                      "Product Detail",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      product.description,
                      style: TextStyle(color: Color(0xFF7C7C7C)),
                    ),
                    SizedBox(height: 15),
                    Divider(),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Text(
                          "Nutritions",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Container(
                          padding: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Color(0xFFEBEBEB),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            "100gr",
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight(600),
                              color: Color(0xFF7C7C7C),
                            ),
                          ),
                        ),
                        SizedBox(width: 20),
                        Icon(Icons.arrow_forward_ios, size: 20),
                      ],
                    ),
                    SizedBox(height: 15),
                    Divider(),
                    SizedBox(height: 15),

                    Row(
                      children: [
                        Text(
                          "Review",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Image.asset("assets/common/stars.png"),
                        SizedBox(width: 20),
                        Icon(Icons.arrow_forward_ios, size: 20),
                      ],
                    ),
                    SizedBox(height: 20),
                    AppButton(text: 'Add To Basket'),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
