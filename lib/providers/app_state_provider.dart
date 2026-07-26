import 'package:flutter/material.dart';
import '../models/user_model.dart';

class AppStateProvider extends ChangeNotifier {
  String userName = '';
  User? selectedUser;

  void setUserName(String name) {
    userName = name;
    notifyListeners();
  }
  void setSelectedUser(User user) {
    selectedUser = user;
    notifyListeners();
  }
}