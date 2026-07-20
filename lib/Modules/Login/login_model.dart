class LoginResponseModel {
  final bool status;
  final String message;
  final UserData? user;
  final String? token;

  LoginResponseModel({
    required this.status,
    required this.message,
    this.user,
    this.token,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    // 🚀 BONGKAR LACI 'data' DULU DI SINI
    final data = json['data'];

    return LoginResponseModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',

      // Ambil user dan token dari dalam laci 'data'
      user: (data != null && data['user'] != null)
          ? UserData.fromJson(data['user'])
          : null,
      token: data != null ? data['token'] : null,
    );
  }
}

class UserData {
  final int id;
  final String username;
  final String email;
  final String role;

  UserData({
    required this.id,
    required this.username,
    required this.email,
    required this.role,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      id: json['id'] ?? 0,
      username: json['username'] ?? 'Admin',
      email: json['email'] ?? '',
      role: json['role'] ?? 'member', // Default kalau null
    );
  }
}
