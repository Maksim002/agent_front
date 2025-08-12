// Модель пользователя
class User {
  final int id;
  final String fullName;
  final String phoneNumber;
  final String password;

  User({
    required this.id,
    required this.fullName,
    required this.phoneNumber,
    required this.password,
  });

  factory User.fromJson(Map<String, dynamic> json) => User(
    id: json['id'] as int,
    fullName: json['fullName'] as String,
    phoneNumber: json['phoneNumber'] as String,
    password: json['password'] as String,
  );
}