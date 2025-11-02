import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _loggedIn = false;
  String? _email;

  bool get loggedIn => _loggedIn;
  String? get email => _email;

  Future<void> loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _loggedIn = prefs.getBool('loggedIn') ?? false;
    _email = prefs.getString('email');
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
    // mock validation: email contains "@" and password len >= 4
    if (!email.contains('@') || password.length < 4) {
      throw Exception('Invalid credentials');
    }
    _loggedIn = true;
    _email = email;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('loggedIn', true);
    await prefs.setString('email', email);
    notifyListeners();
  }

  Future<void> logout() async {
    _loggedIn = false;
    _email = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('loggedIn');
    await prefs.remove('email');
    notifyListeners();
  }
}
