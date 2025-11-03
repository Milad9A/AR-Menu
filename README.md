# AR Menu Visualizer 🍕📱

An augmented reality mobile application for restaurant environments that allows customers to visualize dishes in 3D before ordering.

![Flutter](https://img.shields.io/badge/Flutter-3.9.2-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)
![License](https://img.shields.io/badge/License-Educational-green)

## 📱 Features

- **QR Code Scanning**: Scan menu QR codes to instantly view dish models
- **AR Visualization**: Place 3D holographic models on real surfaces using ARCore/ARKit
- **Interactive Controls**: Rotate, scale, and reposition models in real-time
- **Menu Browser**: Browse all available dishes with descriptions and prices
- **Dish Information**: View detailed information including ingredients and nutrition

## 🎯 Project Goals

This project was created as part of a Mobile Augmented Reality course to demonstrate:

- Integration of AR technology in mobile applications
- Real-world use case implementation (restaurant industry)
- Flutter cross-platform development
- User experience design for AR applications

## 🛠️ Technology Stack

- **Framework**: Flutter 3.9.2
- **Language**: Dart
- **AR Plugin**: ar_flutter_plugin (ARCore for Android, ARKit for iOS)
- **QR Scanner**: mobile_scanner
- **State Management**: Provider
- **3D Models**: glTF/glb format

- Physical device (AR doesn't work on emulators)

## 🚀 Quick Start

### 1. Clone and Install

```bash
cd ar_menu
flutter pub get
```

### 2. Add 3D Models

Download 3D food models in `.glb` format and place them in `assets/models/`:

- pizza.glb
- pasta.glb
- burger.glb
- salad.glb
- dessert.glb

**Recommended sources**: Sketchfab, Poly Pizza, Free3D

### 3. Run the App

```bash
flutter run --release
```

Note: Use `--release` mode for best AR performance.

## 📖 User Guide

### Browsing Menu

1. Open the app to view the menu list
2. Filter dishes by category
3. Tap "View in AR" on any dish

### Scanning QR Codes

1. Tap the "Scan QR" floating button
2. Point camera at a menu QR code
3. App recognizes the dish and shows details
4. Tap "View in AR" to visualize

### AR Visualization

1. Point camera at a flat surface (table/floor)
2. Wait for surface detection
3. Tap on the surface to place the model
4. Use controls:
   - **Slider**: Adjust scale
   - **Rotate button**: Rotate the model
   - **Reset button**: Remove and place again

## 🎨 Customization

### Adding New Dishes

Edit `lib/services/menu_repository.dart` and add a new `Dish` object:

```dart
Dish(
  id: 'new_dish_id',
  name: 'New Dish Name',
  description: 'Delicious description',
  price: 12.99,
  ingredients: ['Ingredient 1', 'Ingredient 2'],
  category: 'Category',
  modelPath: 'assets/models/new_dish.glb',
  imagePath: 'assets/images/new_dish.png',
  qrCode: 'NEW_DISH_QR_CODE',
)
```

### Generating QR Codes

Use any QR code generator with the QR code values from the menu repository:

- PIZZA_MARGHERITA_001
- PASTA_CARBONARA_002
- BURGER_DELUXE_003
- CAESAR_SALAD_004
- CHOCOLATE_CAKE_005

## 📄 License

This project is for educational purposes as part of a Mobile Augmented Reality course.
