import 'package:flutter/material.dart';

import '../../domain/entities/user_entity.dart';

class SignupProvider extends ChangeNotifier {
  UserEntity? user;
  bool isLoading = false;

  void setUser(UserEntity newUser) {
    user = newUser;
    notifyListeners();
  }

  void logout() {
    user = null;
    notifyListeners();
  }
}
