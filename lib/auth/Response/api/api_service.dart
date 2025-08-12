import 'package:agent_flutter/auth/Response/auth_response.dart';
import 'package:agent_flutter/auth/Response/model/login_request.dart';
import 'package:agent_flutter/auth/Response/model/registration_user.dart';
import 'package:agent_flutter/auth/model/User.dart';
import 'package:agent_flutter/utils/common/api_response.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  @POST('/storage/check-password')  // пример авторизации, вернет токен
  Future<ApiResponse<AuthResponse>> login(@Body() LoginRequest request);

  @POST('/api/user')  // пример авторизации, вернет токен
  Future<ApiResponse<User>> registration(@Body() RegistrationUser request);

  @GET('/api/user') // получение профиля пользователя (без токена, если так настроено)
  Future<ApiResponse<User>> getProfile();
}