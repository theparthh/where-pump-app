class UserModel {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String role;
  final String? status;
  final String? joinedDate;
  final int? totalOrders;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    required this.role,
    this.status,
    this.joinedDate,
    this.totalOrders,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id']?.toString() ?? '',
        name: json['name']?.toString() ?? '',
        email: json['email']?.toString() ?? '',
        phone: json['phone']?.toString(),
        role: json['role']?.toString() ?? 'USER',
        status: json['status']?.toString(),
        joinedDate: json['joinedDate']?.toString(),
        totalOrders: json['totalOrders'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'role': role,
        'status': status,
        'joinedDate': joinedDate,
        'totalOrders': totalOrders,
      };
}
