class Dish {
  final String id;
  final String name;
  final String description;
  final double price;
  final List<String> ingredients;
  final String category;
  final String modelPath;
  final String imagePath;
  final String qrCode;

  Dish({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.ingredients,
    required this.category,
    required this.modelPath,
    required this.imagePath,
    required this.qrCode,
  });

  factory Dish.fromJson(Map<String, dynamic> json) {
    return Dish(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      ingredients: List<String>.from(json['ingredients'] as List),
      category: json['category'] as String,
      modelPath: json['modelPath'] as String,
      imagePath: json['imagePath'] as String,
      qrCode: json['qrCode'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'ingredients': ingredients,
      'category': category,
      'modelPath': modelPath,
      'imagePath': imagePath,
      'qrCode': qrCode,
    };
  }
}
