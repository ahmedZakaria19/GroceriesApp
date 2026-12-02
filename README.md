# 🥕 Groceries App

A clean, modern mobile application for online grocery shopping built with **Flutter**. Designed with a focus on simplicity, smooth user onboarding, and an intuitive product discovery experience.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS-lightgrey)

---

## 📱 Screenshots

| Splash Screen | Welcome Screen | Login Screen | Sign Up Screen | Home Screen |
| :---: | :---: | :---: | :---: | :---: |
| <img src="groceries_app/screenshots/splash.png" width="180" alt="Splash Screen"/> | <img src="groceries_app/screenshots/welcome.png" width="180" alt="Welcome Screen"/> | <img src="groceries_app/screenshots/login.png" width="180" alt="Login Screen"/> | <img src="groceries_app/screenshots/signup.png" width="180" alt="Sign Up Screen"/> | <img src="groceries_app/screenshots/home.png" width="180" alt="Home Screen"/> |

| Explore Screen | Beverages Screen | My Cart Screen | Favourite Screen | Account Screen |
| :---: | :---: | :---: | :---: | :---: |
| <img src="groceries_app/screenshots/explore.png" width="180" alt="Explore Screen"/> | <img src="groceries_app/screenshots/beverages.png" width="180" alt="Beverages Screen"/> | <img src="groceries_app/screenshots/cart.png" width="180" alt="My Cart Screen"/> | <img src="groceries_app/screenshots/favoruite.png" width="180" alt="Favourite Screen"/> | <img src="groceries_app/screenshots/account.png" width="180" alt="Account Screen"/> |

---

## ✨ Features

- **Splash & Onboarding:**
  - **Splash Screen:** Branded green splash screen (`SplashScreen`) that automatically navigates to the welcome screen after a 2-second delay.
  - **Welcome Screen:** Full-screen onboarding (`WelcomeScreen`) with a **Get Started** CTA leading to the login flow.
- **User Authentication:**
  - **Login:** Email and password inputs (`AppFormField`), "Forgot Password?" text, **Sign up** switcher, and navigation to `BottomNavBarScreen`.
  - **Sign Up:** Account registration UI with username, email, and obscured password fields, **Login** switcher (`Navigator.pushReplacement`), and navigation to `BottomNavBarScreen`.
- **Home & Store Discovery:**
  - **Location & Search:** Current delivery location header and a `Search Store` bar (`AppSearchField`).
  - **Product Carousels:** Horizontal scrollable sections for **Exclusive Offer**, **Best Selling**, and **Groceries** meats driven by dedicated `ProductModel` lists (`exclusiveOfferProducts`, `bestSellingProducts`, `groceriesProducts`) and reusable `ProductCard` widgets.
  - **Grocery Categories:** Highlighted horizontal category cards (*Pulses* and *Rice*).
- **Explore (`Find Products`):**
  - Product search bar and a 2-column category grid (*Fresh Fruits & Vegetable*, *Cooking Oil & Ghee*, *Meat & Fish*, *Bakery & Snacks*, *Dairy & Eggs*, and *Beverages*) with color-tinted cards and navigation to **Beverages**.
- **Beverages Screen:**
  - Dedicated 2-column product grid accessible from **Explore → Beverages**, populated from `allBeveragesProducts` (*Diet Coke*, *Sprite Can*, *Apple & Grape Juice*, *Orange Juice*, *Coca Cola Can*, *Pepsi Can*).
- **My Cart & Checkout:**
  - Cart item list driven by `allCartProducts` with item details, quantity controls UI (`+` / `-`), and remove icon.
  - **Checkout** modal bottom sheet (`isScrollControlled: true`) displaying `checkoutRows` (*Delivery*, *Payment*, *Promo Code*, *Total Cost*) and a **Place Order** button.
- **Favourite Screen:**
  - Saved products list driven by `allFavoruiteProducts` showing product thumbnails, subtitles, prices, and an **Add All To Cart** button.
- **Account & Profile:**
  - Profile header with avatar, user name, email, and edit icon.
  - Account menu options (*Orders*, *My Details*, *Delivery Address*, *Payment Methods*, *Promo Code*, *Notifications*, *Help*, *About*) and a **Logout** button.
- **Bottom Navigation Bar:** Clean 5-tab navigation (`BottomNavBarScreen`) across **Shop**, **Explore**, **Cart**, **Favourite**, and **Account**.

---

## 🛠️ Tech Stack

- **Framework:** [Flutter](https://flutter.dev/)
- **Language:** [Dart](https://dart.dev/) (`^3.13.7`)
- **Packages:** `cupertino_icons`, `flutter_lints`, `flutter_launcher_icons`
- **UI & Design:** Material Design, Custom Reusable Widgets

---

## 📂 Project Structure

```text
groceries_app/
├── assets/                          # Assets organized by product category & role
│   ├── account/                     # User profile image
│   ├── beverages/                   # Beverage product images
│   ├── categories/                  # Explore category cover thumbnails
│   ├── common/                      # Brand logos, splash & welcome UI assets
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
│   ├── home_screen.dart             # Main shop & product discovery screen
│   ├── login_screen.dart            # User login screen
│   ├── main.dart                    # Application entry point
│   ├── product_model.dart           # ProductModel & section product lists
│   ├── signup_screen.dart           # User registration screen
│   ├── splash_screen.dart           # Branded splash screen
│   └── welcome_screen.dart          # Store onboarding welcome screen
└── screenshots/                     # App UI screenshots
```
