import 'package:agent_flutter/auth/Response/api/api_service.dart';
import 'package:agent_flutter/auth/Response/model/login_request.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';

class PhoneViewModel with ChangeNotifier {
  final api = ApiService(Dio(), baseUrl: 'https://agent-backend-wqzb.onrender.com');
  var mask = "+996 ___ __ __ __";

  Future<void> loginUser(String phone, String password) async {
    final request = LoginRequest(phoneNumber: "+9965530711676", password: "Qwerty123\$");
    try {
      final response = await api.login(request);
      if (response.status == 'SUCCESS' && response.data != null) {
        final token = response.data!.token;
        print('Token: $token');
        // Сохрани токен, например, SharedPreferences
      } else {
        print('Ошибка: ${response.message}');
      }
    } catch (e) {
      print('Ошибка при логине: $e');
    }
  }

  bool validPhone(String phone) {
    if (phone.length == 17) {
      loginUser("+9965530711676", "Qwerty1234\$");
      return false;
    }
    return false;
  }
}
