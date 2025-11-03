import 'package:flutter/material.dart';
import '../models/dish.dart';
import '../services/menu_repository.dart';

/// Provider for managing menu state
class MenuProvider extends ChangeNotifier {
  final MenuRepository _repository = MenuRepository();
  Dish? _selectedDish;
  String _selectedCategory = 'All';

  Dish? get selectedDish => _selectedDish;
  String get selectedCategory => _selectedCategory;

  List<Dish> get dishes {
    if (_selectedCategory == 'All') {
      return _repository.getAllDishes();
    }
    return _repository.getDishesByCategory(_selectedCategory);
  }

  List<String> get categories {
    return ['All', ..._repository.getCategories()];
  }

  void selectDish(Dish dish) {
    _selectedDish = dish;
    notifyListeners();
  }

  void clearSelection() {
    _selectedDish = null;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  Dish? getDishByQRCode(String qrCode) {
    return _repository.getDishByQRCode(qrCode);
  }

  Dish? getDishById(String id) {
    return _repository.getDishById(id);
  }
}
