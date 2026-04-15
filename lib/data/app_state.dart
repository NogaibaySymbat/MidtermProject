import 'package:flutter/material.dart';
import '../models/coffee_model.dart';
import 'coffee_data.dart';

class AppState extends ChangeNotifier {
  final List<CoffeeItem> _allCoffees = CoffeeData.getAllCoffees();
  final List<CartItem> _cart = [];
  UserModel? _currentUser;
  String _selectedCategory = 'Hot Coffee';
  bool _isLoggedIn = false;

  List<CoffeeItem> get allCoffees => _allCoffees;
  List<CartItem> get cart => _cart;
  UserModel? get currentUser => _currentUser;
  String get selectedCategory => _selectedCategory;
  bool get isLoggedIn => _isLoggedIn;

  List<CoffeeItem> get filteredCoffees =>
      _allCoffees.where((c) => c.category == _selectedCategory).toList();

  List<CoffeeItem> get favoriteCoffees =>
      _allCoffees.where((c) => c.isFavorite).toList();

  int get cartItemCount => _cart.fold(0, (sum, item) => sum + item.quantity);
  double get cartTotal => _cart.fold(0.0, (sum, item) => sum + item.total);

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleFavorite(String id) {
    final index = _allCoffees.indexWhere((c) => c.id == id);
    if (index != -1) {
      _allCoffees[index].isFavorite = !_allCoffees[index].isFavorite;
      notifyListeners();
    }
  }

  void addToCart(CoffeeItem coffee, String milk, String size) {
    final existing = _cart.indexWhere(
          (item) =>
      item.coffee.id == coffee.id &&
          item.selectedMilk == milk &&
          item.selectedSize == size,
    );
    if (existing != -1) {
      _cart[existing].quantity++;
    } else {
      _cart.add(CartItem(coffee: coffee, selectedMilk: milk, selectedSize: size));
    }
    notifyListeners();
  }

  void removeFromCart(int index) {
    _cart.removeAt(index);
    notifyListeners();
  }

  void updateQuantity(int index, int delta) {
    _cart[index].quantity += delta;
    if (_cart[index].quantity <= 0) {
      _cart.removeAt(index);
    }
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    if (_currentUser != null) {
      _currentUser!.orders++;
      _currentUser!.points += 20;
    }
    notifyListeners();
  }

  void login(String name, String email, String phone) {
    _currentUser = UserModel(name: name, email: email, phone: phone, orders: 0, points: 0);
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateProfile(String name, String email, String phone) {
    if (_currentUser != null) {
      _currentUser!.name = name;
      _currentUser!.email = email;
      _currentUser!.phone = phone;
      notifyListeners();
    }
  }

  List<CoffeeItem> search(String query) {
    if (query.isEmpty) return [];
    return _allCoffees
        .where(
          (c) =>
      c.name.toLowerCase().contains(query.toLowerCase()) ||
          c.category.toLowerCase().contains(query.toLowerCase()),
    )
        .toList();
  }
}