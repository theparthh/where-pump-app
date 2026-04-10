class RegisterRequestModel {
  final String name;
  final String email;
  final String phone;
  final String password;
  final String role;

  RegisterRequestModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    this.role = 'USER',
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'phone': phone,
        'password': password,
        'role': role,
      };
}
