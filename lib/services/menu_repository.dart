import '../models/dish.dart';

/// Repository for managing menu dishes
class MenuRepository {
  static final MenuRepository _instance = MenuRepository._internal();
  factory MenuRepository() => _instance;
  MenuRepository._internal();

  final List<Dish> _dishes = [
    Dish(
      id: 'pizza_margherita',
      name: 'Pizza Margherita',
      description:
          'Classic Italian pizza with tomato sauce, mozzarella, fresh basil, and olive oil',
      price: 12.99,
      ingredients: [
        'Tomato Sauce',
        'Mozzarella',
        'Fresh Basil',
        'Olive Oil',
        'Pizza Dough',
      ],
      category: 'Pizza',
      modelPath: 'assets/models/pizza.glb',
      imagePath: 'assets/images/pizza.png',
      qrCode: 'PIZZA_MARGHERITA_001',
    ),
    Dish(
      id: 'pasta_carbonara',
      name: 'Pasta Carbonara',
      description:
          'Creamy pasta with eggs, pecorino cheese, guanciale, and black pepper',
      price: 14.99,
      ingredients: [
        'Spaghetti',
        'Eggs',
        'Pecorino Cheese',
        'Guanciale',
        'Black Pepper',
      ],
      category: 'Pasta',
      modelPath: 'assets/models/pasta.glb',
      imagePath: 'assets/images/pasta.png',
      qrCode: 'PASTA_CARBONARA_002',
    ),
    Dish(
      id: 'burger_deluxe',
      name: 'Deluxe Burger',
      description:
          'Premium beef burger with cheddar cheese, lettuce, tomato, onion, and special sauce',
      price: 13.99,
      ingredients: [
        'Beef Patty',
        'Cheddar Cheese',
        'Lettuce',
        'Tomato',
        'Onion',
        'Brioche Bun',
        'Special Sauce',
      ],
      category: 'Burger',
      modelPath: 'assets/models/burger.glb',
      imagePath: 'assets/images/burger.png',
      qrCode: 'BURGER_DELUXE_003',
    ),
    Dish(
      id: 'caesar_salad',
      name: 'Caesar Salad',
      description:
          'Fresh romaine lettuce with Caesar dressing, croutons, and parmesan cheese',
      price: 9.99,
      ingredients: [
        'Romaine Lettuce',
        'Caesar Dressing',
        'Croutons',
        'Parmesan Cheese',
        'Cherry Tomatoes',
      ],
      category: 'Salad',
      modelPath: 'assets/models/salad.glb',
      imagePath: 'assets/images/salad.png',
      qrCode: 'CAESAR_SALAD_004',
    ),
    Dish(
      id: 'chocolate_cake',
      name: 'Chocolate Lava Cake',
      description:
          'Decadent chocolate cake with molten center, served with vanilla ice cream',
      price: 7.99,
      ingredients: [
        'Dark Chocolate',
        'Butter',
        'Eggs',
        'Sugar',
        'Flour',
        'Vanilla Ice Cream',
      ],
      category: 'Dessert',
      modelPath: 'assets/models/dessert.glb',
      imagePath: 'assets/images/dessert.png',
      qrCode: 'CHOCOLATE_CAKE_005',
    ),
  ];

  List<Dish> getAllDishes() {
    return List.unmodifiable(_dishes);
  }

  Dish? getDishById(String id) {
    try {
      return _dishes.firstWhere((dish) => dish.id == id);
    } catch (e) {
      return null;
    }
  }

  Dish? getDishByQRCode(String qrCode) {
    try {
      return _dishes.firstWhere((dish) => dish.qrCode == qrCode);
    } catch (e) {
      return null;
    }
  }

  List<Dish> getDishesByCategory(String category) {
    return _dishes.where((dish) => dish.category == category).toList();
  }

  List<String> getCategories() {
    return _dishes.map((dish) => dish.category).toSet().toList();
  }
}
