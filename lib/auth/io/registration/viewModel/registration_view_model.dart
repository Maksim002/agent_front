import 'package:agent_flutter/auth/Response/api/api_service.dart';
import 'package:agent_flutter/auth/Response/model/registration_user.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class RegistrationViewModel with ChangeNotifier {
  final api = ApiService(Dio(), baseUrl: 'https://agent-backend-wqzb.onrender.com');
  var mask = "+996 ___ __ __ __";

  Future<void> registration(RegistrationUser request) async {
    try {
      final response = await api.registration(request);
      if (response.status == 'SUCCESS' && response.data != null) {
        final token = response.data;
        print('Token: $token');
        // Сохрани токен, например, SharedPreferences
      } else {
        print('Ошибка: ${response.message}');
      }
    } catch (e) {
      print('Ошибка при логине: $e');
    }
  }
}