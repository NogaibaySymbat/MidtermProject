class CoffeeItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final double rating;
  final int reviews;
  final String imageAsset;
  final String category;
  final List<String> milkOptions;
  final List<String> sizes;
  bool isFavorite;

  CoffeeItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.imageAsset,
    required this.category,
    required this.milkOptions,
    required this.sizes,
    this.isFavorite = false,
  });
}

class CartItem {
  final CoffeeItem coffee;
  String selectedMilk;
  String selectedSize;
  int quantity;

  CartItem({
    required this.coffee,
    required this.selectedMilk,
    required this.selectedSize,
    this.quantity = 1,
  });

  double get total => coffee.price * quantity;
}

class UserModel {
  String name;
  String email;
  String phone;
  int orders;
  int points;

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    this.orders = 0,
    this.points = 0,
  });
}