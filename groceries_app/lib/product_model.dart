class ProductModel {
  String imagePath;
  String title;
  String subTitle;
  int count;
  double price;
  ProductModel({
    required this.imagePath,
    required this.title,
    required this.subTitle,
    this.count = 1,
    required this.price,
  });
}

List<ProductModel> allCartProducts = [
  ProductModel(
    imagePath: 'assets/vegetables/pepper.png',
    title: 'Bell Pepper Red',
    subTitle: '1kg, Price',
    price: 4.99,
  ),
  ProductModel(
    imagePath: 'assets/eggs/egg.png',
    title: 'Egg Chicken Red',
    subTitle: '4pcs, Price',
    price: 1.99,
  ),
  ProductModel(
    imagePath: 'assets/fruits/banana.png',
    title: 'Organic Bananas',
    subTitle: '12kg, Price',
    price: 3.00,
  ),
  ProductModel(
    imagePath: 'assets/vegetables/ginger.png',
    title: 'Ginger',
    subTitle: '250gm, Price',
    price: 2.99,
  ),
];

List<ProductModel> allFavoruiteProducts = [
  ProductModel(imagePath: 'assets/beverages/sprite_can.png', title: 'Sprite Can', subTitle: '325ml, Price', price: 1.50),
  ProductModel(imagePath: 'assets/beverages/diet_coke.png', title: 'Diet Coke', subTitle: '355ml, Price', price: 1.99),
  ProductModel(imagePath: 'assets/beverages/apple_juice.png', title: 'Apple & Grape Juice', subTitle: '2L, Price', price: 15.50),
  ProductModel(imagePath: 'assets/beverages/coca_cola.png', title: 'Coca Cola Can', subTitle: '325ml, Price', price: 4.99),
  ProductModel(imagePath: 'assets/beverages/pepsi.png', title: 'Pepsi Can ', subTitle: '330ml, Price', price: 4.99),
  ProductModel(
    imagePath: 'assets/fruits/banana.png',
    title: 'Organic Bananas',
    subTitle: '12kg, Price',
    price: 3.00,
  ),
  ProductModel(
    imagePath: 'assets/vegetables/ginger.png',
    title: 'Ginger',
    subTitle: '250gm, Price',
    price: 2.99,
  ),
  ProductModel(
    imagePath: 'assets/vegetables/pepper.png',
    title: 'Bell Pepper Red',
    subTitle: '1kg, Price',
    price: 4.99,
  ),
];

List<ProductModel> exclusiveOfferProducts = [
  ProductModel(
    imagePath: 'assets/fruits/banana.png',
    title: 'Organic Bananas',
    subTitle: '7pcs, Price',
    price: 4.99,
  ),
  ProductModel(
    imagePath: 'assets/fruits/apple.png',
    title: 'Red Apple',
    subTitle: '1kg, Price',
    price: 4.99,
  ),
  ProductModel(
    imagePath: 'assets/vegetables/carrot.png',
    title: 'carrot',
    subTitle: '1kg, Price',
    price: 4.99,
  ),
];

List<ProductModel> bestSellingProducts = [
  ProductModel(
    imagePath: 'assets/vegetables/pepper.png',
    title: 'Red pepper',
    subTitle: '1kg, Price',
    price: 4.99,
  ),
  ProductModel(
    imagePath: 'assets/vegetables/ginger.png',
    title: 'Organic ginger',
    subTitle: '1kg, Price',
    price: 4.99,
  ),
  ProductModel(
    imagePath: 'assets/vegetables/carrot.png',
    title: 'carrot',
    subTitle: '1kg, Price',
    price: 4.99,
  ),
];

List<ProductModel> groceriesProducts = [
  ProductModel(
    imagePath: 'assets/meat/beef.png',
    title: 'Beef Bone',
    subTitle: '1kg, Price',
    price: 4.99,
  ),
  ProductModel(
    imagePath: 'assets/meat/chicken.png',
    title: 'Broiler Chicken',
    subTitle: '1kg, Price',
    price: 4.99,
  ),
];

List<ProductModel> allBeveragesProducts = [
  ProductModel(
    imagePath: 'assets/beverages/diet_coke.png',
    title: 'Diet Coke',
    subTitle: '355ml, Price',
    price: 1.99,
  ),
  ProductModel(
    imagePath: 'assets/beverages/sprite_can.png',
    title: 'Sprite Can',
    subTitle: '325ml, Price',
    price: 1.50,
  ),
  ProductModel(
    imagePath: 'assets/beverages/apple_juice.png',
    title: 'Apple & Grape \nJuice',
    subTitle: '2L, Price',
    price: 15.99,
  ),
  ProductModel(
    imagePath: 'assets/beverages/orange_juice.png',
    title: 'Orange Juice',
    subTitle: '2L, Price',
    price: 15.99,
  ),
  ProductModel(
    imagePath: 'assets/beverages/coca_cola.png',
    title: 'Coca Cola Can',
    subTitle: '325ml, Price',
    price: 4.99,
  ),
  ProductModel(
    imagePath: 'assets/beverages/pepsi.png',
    title: 'Pepsi Can ',
    subTitle: '330ml, Price',
    price: 4.99,
  ),
];
