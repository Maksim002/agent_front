import 'package:flutter/cupertino.dart';

class PinViewModel with ChangeNotifier {
  final lengthPin = 4;

  bool validPin(String pin) {
    if (pin == "2134") {
      return true;
    }
    return false;
  }
}