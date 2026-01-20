import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Dummy Login
  Future<String?> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1)); // network delay
    _isLoading = false;
    notifyListeners();
    if (email == "test@example.com" && password == "password123") {
      return null; // Success
    }
    return "Invalid email or password.";
  }

  // Dummy Registration
  Future<String?> register(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
    _isLoading = false;
    notifyListeners();
    return null; // success message
  }
}
