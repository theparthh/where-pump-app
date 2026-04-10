/// Pure domain object — no Dio, no JSON, no Flutter dependencies.
class AuthEntity {
  const AuthEntity({
    required this.token,
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.role,
  });

  final String token;
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String role;
}
