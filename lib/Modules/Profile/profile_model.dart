import 'package:get/get.dart';

class UserProfileModel {
  final String name;
  final String email;
  final String role;
  final String phone;
  final String avatar;

  UserProfileModel({
    required this.name,
    required this.email,
    required this.role,
    required this.phone,
    required this.avatar,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      // Kalau name kosong, ambil username. Kalau kosong juga, kasih default 'Admin'
      name: json['name'] ?? json['username'] ?? 'Admin',
      email: json['email'] ?? '',
      // Kapital huruf pertama buat role
      role: (json['role'] ?? 'Administrator').toString().capitalizeFirst ??
          'Administrator',
      phone: json['phone'] ?? '-',
      avatar: (json['avatar'] != null && json['avatar'].toString().isNotEmpty)
          ? json['avatar']
          : 'https://i.pravatar.cc/300',
    );
  }
}
