import 'package:flutter/cupertino.dart';

class PasswordViewModel with ChangeNotifier {
  bool validPassword(String password) {
    if (password == "Qwerty123") {
      return true;
    }
    return false;
  }
}