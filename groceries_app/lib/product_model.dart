class ProductModel {
  final String imagePath;
  final String title;
  final String subTitle;
  final String description;
  int count;
  final double price;

  ProductModel({
    required this.imagePath,
    required this.title,
    required this.subTitle,
    required this.description,
    this.count = 1,
    required this.price,
  });
}

final ProductModel _bellPepperRed = ProductModel(
  imagePath: 'assets/vegetables/pepper.png',
  title: 'Bell Pepper Red',
  subTitle: '1kg, Price',
  description:
      'Fresh, crisp red bell peppers packed with vitamin C and natural sweetness, ideal for salads, roasting, and stir-fries.',
  price: 4.99,
);

final ProductModel _eggChickenRed = ProductModel(
  imagePath: 'assets/eggs/egg.png',
  title: 'Egg Chicken Red',
  subTitle: '4pcs, Price',
  description:
      'Farm-fresh brown chicken eggs rich in protein and essential nutrients for everyday cooking and baking.',
  price: 1.99,
);

final ProductModel _organicBananas = ProductModel(
  imagePath: 'assets/fruits/banana.png',
  title: 'Organic Bananas',
  subTitle: '7pcs, Price',
  description:
      'Naturally ripened organic bananas, sweet and rich in potassium for a quick, healthy energy boost.',
  price: 4.99,
);

final ProductModel _ginger = ProductModel(
  imagePath: 'assets/vegetables/ginger.png',
  title: 'Ginger',
  subTitle: '250gm, Price',
  description:
      'Aromatic fresh ginger root with a warm, zesty flavor, great for teas, marinades, and daily cooking.',
  price: 2.99,
);

final ProductModel _redApple = ProductModel(
  imagePath: 'assets/fruits/apple.png',
  title: 'Red Apple',
  subTitle: '1kg, Price',
  description:
      'Apples are nutritious. Apples may be good for weight loss. Apples may be good for your heart as part of a healthful and varied diet.',
  price: 4.99,
);

final ProductModel _carrot = ProductModel(
  imagePath: 'assets/vegetables/carrot.png',
  title: 'Carrot',
  subTitle: '1kg, Price',
  description:
      'Crunchy, sweet farm carrots loaded with beta-carotene and fiber, perfect for snacking, soups, and fresh juices.',
  price: 4.99,
);

final ProductModel _beefBone = ProductModel(
  imagePath: 'assets/meat/beef.png',
  title: 'Beef Bone',
  subTitle: '1kg, Price',
  description:
      'Freshly cut quality beef bone ideal for slow-cooked stews, rich broths, and hearty traditional dishes.',
  price: 4.99,
);

final ProductModel _broilerChicken = ProductModel(
  imagePath: 'assets/meat/chicken.png',
  title: 'Broiler Chicken',
  subTitle: '1kg, Price',
  description:
      'Tender, fresh broiler chicken cleaned and prepared for grilling, roasting, or everyday family meals.',
  price: 4.99,
);

final ProductModel _dietCoke = ProductModel(
  imagePath: 'assets/beverages/diet_coke.png',
  title: 'Diet Coke',
  subTitle: '355ml, Price',
  description:
      'Crisp, refreshing sugar-free cola with zero calories and the classic Diet Coke taste.',
  price: 1.99,
);

final ProductModel _spriteCan = ProductModel(
  imagePath: 'assets/beverages/sprite_can.png',
  title: 'Sprite Can',
  subTitle: '325ml, Price',
  description:
      'Chilled lemon-lime sparkling soda with a crisp, clean citrus taste that refreshes instantly.',
  price: 1.50,
);

final ProductModel _appleGrapeJuice = ProductModel(
  imagePath: 'assets/beverages/apple_juice.png',
  title: 'Apple & Grape Juice',
  subTitle: '2L, Price',
  description:
      'Smooth blend of sweet apples and rich grapes with no artificial colors, great for sharing with family.',
  price: 15.99,
);

final ProductModel _orangeJuice = ProductModel(
  imagePath: 'assets/beverages/orange_juice.png',
  title: 'Orange Juice',
  subTitle: '2L, Price',
  description:
      'Refreshing orange juice bursting with citrus flavor and vitamin C for a bright start to your day.',
  price: 15.99,
);

final ProductModel _cocaColaCan = ProductModel(
  imagePath: 'assets/beverages/coca_cola.png',
  title: 'Coca Cola Can',
  subTitle: '325ml, Price',
  description:
      'Classic ice-cold Coca-Cola sparkling beverage delivering timeless refreshment in a convenient can.',
  price: 4.99,
);

final ProductModel _pepsiCan = ProductModel(
  imagePath: 'assets/beverages/pepsi.png',
  title: 'Pepsi Can',
  subTitle: '330ml, Price',
  description:
      'Bold, fizzy Pepsi cola served chilled for a crisp and refreshing taste with any meal.',
  price: 4.99,
);

final List<ProductModel> allProducts = [
  _bellPepperRed,
  _eggChickenRed,
  _organicBananas,
  _ginger,
  _redApple,
  _carrot,
  _beefBone,
  _broilerChicken,
  _dietCoke,
  _spriteCan,
  _appleGrapeJuice,
  _orangeJuice,
  _cocaColaCan,
  _pepsiCan,
];

List<ProductModel> allCartProducts = [
  _bellPepperRed,
  _eggChickenRed,
  _organicBananas,
  _ginger,
];

List<ProductModel> allFavoruiteProducts = [
  _spriteCan,
  _dietCoke,
  _appleGrapeJuice,
  _cocaColaCan,
  _pepsiCan,
  _organicBananas,
  _ginger,
  _bellPepperRed,
];

List<ProductModel> exclusiveOfferProducts = [
  _organicBananas,
  _redApple,
  _carrot,
];

List<ProductModel> bestSellingProducts = [
  _bellPepperRed,
  _ginger,
  _carrot,
];

List<ProductModel> groceriesProducts = [
  _beefBone,
  _broilerChicken,
];

List<ProductModel> allBeveragesProducts = [
  _dietCoke,
  _spriteCan,
  _appleGrapeJuice,
  _orangeJuice,
  _cocaColaCan,
  _pepsiCan,
];
