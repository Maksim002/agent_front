import 'package:flutter/cupertino.dart';
import '../theme/app_dimensions.dart';

abstract class BaseStateFul<T extends StatefulWidget> extends State<T> {

  @override
  void initState() {
    super.initState();
    // Можно здесь инициализацию параметров или логику писать
  }

  void hideKeyboard() {
    FocusScope.of(context).unfocus();
  }
}