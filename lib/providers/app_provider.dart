import 'package:flutter/material.dart';
import '../models/user.dart';

class AppProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isDarkMode = false;
  int _currentBottomNavIndex = 0;

  User? get currentUser => _currentUser;
  bool get isDarkMode => _isDarkMode;
  int get currentBottomNavIndex => _currentBottomNavIndex;

  void setCurrentUser(User? user) {
    _currentUser = user;
    notifyListeners();
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void setBottomNavIndex(int index) {
    _currentBottomNavIndex = index;
    notifyListeners();
  }

  // 模拟用户登录
  void login() {
    _currentUser = const User(
      id: '1',
      username: '测试用户',
      email: 'test@example.com',
      createdAt: DateTime.now(),
    );
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}
