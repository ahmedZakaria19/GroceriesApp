# 🥕 Groceries App

A clean, modern mobile application for online grocery shopping built with **Flutter**. Designed with a focus on simplicity, smooth user onboarding, and an intuitive product discovery experience.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey)

---

## 📱 Screenshots

| Splash Screen | Welcome Screen | Login Screen | Sign Up Screen |
| :---: | :---: | :---: | :---: |
| <img src="groceries_app/screenshots/splash.png" width="180" alt="Splash Screen"/> | <img src="groceries_app/screenshots/welcome.png" width="180" alt="Welcome Screen"/> | <img src="groceries_app/screenshots/login.png" width="180" alt="Login Screen"/> | <img src="groceries_app/screenshots/signup.png" width="180" alt="Sign Up Screen"/> |

| Home Screen | Explore Screen | Beverages Screen | Product Details Screen |
| :---: | :---: | :---: | :---: |
| <img src="groceries_app/screenshots/home.png" width="180" alt="Home Screen"/> | <img src="groceries_app/screenshots/explore.png" width="180" alt="Explore Screen"/> | <img src="groceries_app/screenshots/beverages.png" width="180" alt="Beverages Screen"/> | <img src="groceries_app/screenshots/product_details.png" width="180" alt="Product Details Screen"/> |

| My Cart Screen | Favourite Screen | Account Screen |
| :---: | :---: | :---: |
| <img src="groceries_app/screenshots/cart.png" width="180" alt="My Cart Screen"/> | <img src="groceries_app/screenshots/favoruite.png" width="180" alt="Favourite Screen"/> | <img src="groceries_app/screenshots/account.png" width="180" alt="Account Screen"/> |

---

## ✨ Features

- **Splash & Onboarding:**
  - **Splash Screen:** Branded green splash screen (`SplashScreen`) that safely checks `mounted` and navigates to the welcome screen after a 2-second delay.
  - **Welcome Screen:** Full-screen onboarding (`WelcomeScreen`) with a **Get Started** CTA leading to the login flow.
- **User Authentication:**
  - **Login:** Email and password inputs (`AppFormField`), "Forgot Password?" text, **Sign up** navigation, and `Navigator.pushAndRemoveUntil` transition to `BottomNavBarScreen`.
  - **Sign Up:** Account registration UI with username, email, and obscured password fields, **Login** return navigation (`Navigator.pop`), and `Navigator.pushAndRemoveUntil` transition to `BottomNavBarScreen`.
- **Home & Store Discovery:**
  - **Location & Search:** Current delivery location header and a `Search Store` bar (`AppSearchField`).
  - **Promotional Banner Slider:** Auto-playing image carousel powered by `carousel_slider` displaying banners from `assets/banners/`.
  - **Product Carousels:** Horizontal scrollable sections for **Exclusive Offer**, **Best Selling**, and **Groceries** meats driven by a centralized `allProducts` catalog (`ProductModel`) and reusable `ProductCard` widgets.
  - **Grocery Categories:** Highlighted horizontal category cards (*Pulses* and *Rice*).
- **Explore (`Find Products`):**
  - Product search bar and a 2-column category grid (*Fresh Fruits & Vegetable*, *Cooking Oil & Ghee*, *Meat & Fish*, *Bakery & Snacks*, *Dairy & Eggs*, and *Beverages*) with color-tinted cards and navigation to **Beverages**.
- **Beverages Screen:**
  - Dedicated 2-column product grid accessible from **Explore → Beverages**, populated from `allBeveragesProducts` (*Diet Coke*, *Sprite Can*, *Apple & Grape Juice*, *Orange Juice*, *Coca Cola Can*, *Pepsi Can*).
- **Product Details Screen:**
  - Accessible from any `ProductCard` or `FavoruiteCard` (`ProductDetailScreen`), featuring a rounded product header with back & share actions, favourite icon, quantity selector UI (`+` / `-`), price, custom per-product `description`, **Nutritions** badge, **Review** rating, and an **Add To Basket** button.
- **My Cart, Checkout & Order Confirmation:**
  - Cart item list driven by `allCartProducts` with item details, quantity controls UI (`+` / `-`), and remove icon.
  - **Checkout** modal bottom sheet (`isScrollControlled: true`) displaying `checkoutRows` (*Delivery*, *Payment*, *Promo Code*, *Total Cost*) and a **Place Order** button navigating to `OrderAcceptedScreen`.
  - **Order Accepted Screen:** Confirmation illustration (`assets/common/accept.png`), order status message, **Track Order** button, and **Back to home** navigation (`Navigator.pushAndRemoveUntil` to `BottomNavBarScreen`).
- **Favourite Screen:**
  - Saved products list driven by `allFavoruiteProducts` showing product thumbnails, subtitles, prices, navigation to `ProductDetailScreen`, and an **Add All To Cart** button.
- **Account & Profile:**
  - Profile header with avatar, user name, email, and edit icon.
  - Account menu options (*Orders*, *My Details*, *Delivery Address*, *Payment Methods*, *Promo Code*, *Notifications*, *Help*, *About*) and a **Logout** button.
- **Bottom Navigation Bar:** Clean 5-tab navigation (`BottomNavBarScreen`) across **Shop**, **Explore**, **Cart**, **Favourite**, and **Account**.

---

## 🛠️ Tech Stack

- **Framework:** [Flutter](https://flutter.dev/)
- **Language:** [Dart](https://dart.dev/) (`^3.13.7`)
- **Packages:** `carousel_slider`, `cupertino_icons`, `flutter_lints`, `flutter_launcher_icons`
- **UI & Design:** Material Design, Custom Reusable Widgets

---

## 📂 Project Structure

```text
groceries_app/
├── assets/                          # Assets organized by product category & role
│   ├── account/                     # User profile image
│   ├── banners/                     # Home promotional banner carousel images
│   ├── beverages/                   # Beverage product images
│   ├── categories/                  # Explore category cover thumbnails
│   ├── common/                      # Brand logos, splash, welcome & order UI assets
│   ├── eggs/                        # Dairy & eggs images
│   ├── fruits/                      # Fruit product images
│   ├── groceries/                   # Pulses & rice images
│   ├── icons/                       # Android launcher & adaptive icon assets
│   ├── meat/                        # Meat product images
│   └── vegetables/                  # Vegetable product images
├── lib/
│   ├── widgets/                     # Reusable custom UI components
│   │   ├── app_button.dart
│   │   ├── app_form_field.dart
│   │   ├── app_home_row.dart
│   │   ├── app_product_card.dart
│   │   ├── app_product_horizontal_list.dart
│   │   └── app_search_field.dart
│   ├── account_screen.dart          # User profile & account settings screen
│   ├── beverages_screen.dart        # Beverages category product grid screen
│   ├── bottom_nav_bar_screen.dart   # 5-tab bottom navigation wrapper
│   ├── cart_screen.dart             # Shopping cart & checkout bottom sheet
│   ├── checkout_model.dart          # Checkout rows data model
│   ├── explore_screen.dart          # Product categories & search screen
│   ├── favoruite_screen.dart        # Favourite products screen
│   ├── groceries_app.dart           # Root MaterialApp widget
│   ├── home_screen.dart             # Main shop, banner slider & product discovery
│   ├── login_screen.dart            # User login screen
│   ├── main.dart                    # Application entry point
│   ├── order_accepted_screen.dart   # Order confirmation screen
│   ├── product_detail_screen.dart   # Product details & description screen
│   ├── product_model.dart           # ProductModel, allProducts & section lists
│   ├── signup_screen.dart           # User registration screen
│   ├── splash_screen.dart           # Branded splash screen
│   └── welcome_screen.dart          # Store onboarding welcome screen
└── screenshots/                     # App UI screenshots
```
