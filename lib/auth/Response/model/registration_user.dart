
class  RegistrationUser {
  final String fullName;
  final String phoneNumber;
  final String password;

  RegistrationUser(this.fullName, this.phoneNumber, this.password);

  Map<String, dynamic> toJson() => {
    'fullName': fullName,
    'phoneNumber': phoneNumber,
    'password': password
  };
}