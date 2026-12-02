# Groceries App 🥕

A clean, modern Flutter groceries shopping UI application featuring product browsing, category exploration, beverages listing, shopping cart with a checkout bottom sheet, favourites, user account, and authentication screens.

---

## 📱 Screenshots

| Login | Sign Up | Home | Explore |
| :---: | :---: | :---: | :---: |
| ![Login](screenshots/login.png) | ![Sign Up](screenshots/signup.png) | ![Home](screenshots/home.png) | ![Explore](screenshots/explore.png) |

| Beverages | My Cart | Favourite | Account |
| :---: | :---: | :---: | :---: |
| ![Beverages](screenshots/beverages.png) | ![My Cart](screenshots/cart.png) | ![Favourite](screenshots/favoruite.png) | ![Account](screenshots/account.png) |

---

## ✨ Implemented Screens & UI Features

- **Authentication UI:** `LoginScreen` and `SignupScreen` with custom underlined form fields (`AppFormField`) and primary action buttons (`AppButton`).
- **Bottom Navigation (`BottomNavBarScreen`):** 5-tab navigation across **Shop**, **Explore**, **Cart**, **Favourite**, and **Account**.
- **Home / Shop (`HomeScreen`):** Search bar, location header, horizontal **Exclusive Offer**, **Best Selling**, and **Groceries** product lists alongside category cards (**Pulses**, **Rice**).
- **Explore (`ExploreScreen`) & Beverages (`BeveragesScreen`):** 2-column category grid with navigation to the **Beverages** products grid.
- **My Cart (`CartScreen`):** Cart item list with quantity controls (`+` / `-`), remove icon, and a **Checkout** modal bottom sheet (`Delivery`, `Payment`, `Promo Code`, `Total Cost`).
- **Favourite (`FavoruiteScreen`):** Saved items list with price display and **Add All To Cart** action button.
- **Account (`AccountScreen`):** Profile header with avatar and structured account menu rows (`Orders`, `My Details`, `Delivery Address`, `Payment Methods`, `Promo Code`, `Notifications`, `Help`, `About`, and `Logout`).

---

## 📂 Project Structure

```text
├── assets/
│   ├── account/        # Profile image
│   ├── beverages/      # Beverage product images
│   ├── categories/     # Category cover thumbnails
│   ├── common/         # Shared brand logo (carrot.png)
│   ├── eggs/           # Dairy & eggs product images
│   ├── fruits/         # Fruit product images
│   ├── groceries/      # Grains & pulses images
│   ├── icons/          # App launcher icons
│   ├── meat/           # Meat product images
│   └── vegetables/     # Vegetable product images
├── lib/
│   ├── widgets/        # Reusable UI components (AppButton, ProductCard, AppFormField, etc.)
│   ├── account_screen.dart
│   ├── beverages_screen.dart
│   ├── bottom_nav_bar_screen.dart
│   ├── cart_screen.dart
│   ├── checkout_model.dart
│   ├── explore_screen.dart
│   ├── favoruite_screen.dart
│   ├── groceries_app.dart
│   ├── home_screen.dart
│   ├── login_screen.dart
│   ├── main.dart
│   ├── product_model.dart
│   └── signup_screen.dart
└── screenshots/        # App UI screenshots
```

---

## 🛠️ Tech Stack

- **Framework:** Flutter (`uses-material-design: true`)
- **Dart SDK:** `^3.13.7`
- **Dependencies:** `cupertino_icons`
- **Dev Dependencies:** `flutter_lints`, `flutter_launcher_icons` (Android adaptive launcher icon configured)

---

## 🚀 Getting Started

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd groceries_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```
