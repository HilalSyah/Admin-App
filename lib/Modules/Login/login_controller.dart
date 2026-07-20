import 'dart:convert';
import 'package:arion_app_admin/Core/Utils/api_endpoints.dart';
import 'package:arion_app_admin/Modules/Login/login_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  var isPasswordHidden = true.obs;
  var isLoading = false.obs;

  final box = GetStorage();

  void login() async {
    // Validasi input kosong
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        'Validasi Gagal',
        'Email dan Password wajib diisi!',
        backgroundColor: const Color(0xFFFF1655),
        colorText: Colors.white,
        snackPosition: SnackPosition.TOP,
      );
      return;
    }

    isLoading.value = true;

    try {
      final response = await http.post(
        Uri.parse(ApiEndpoints.login),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );

      final jsonResponse = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // 🚀 BUGS 1 FIX: Kita harus masuk dulu ke dalam object 'data'
        final responseData = jsonResponse['data'];

        // Baru kita parsing ke Model
        final result = LoginResponseModel.fromJson(responseData);

        // 🚀 BUGS 2 FIX: Kita pakai .toLowerCase() biar mau 'Admin' atau 'admin' tetep tembus
        if (result.user != null && result.user!.role.toLowerCase() == 'admin') {
          // Simpen data di local storage
          box.write('token', result.token);
          box.write('admin_name', result.user!.username); // Udah pakai username
          box.write('admin_email', result.user!.email);

          // Arahin ke Dashboard (Pindah dan hapus history route)
          Get.offAllNamed('/navbar');
        } else {
          // Kalau bukan admin (member yang iseng)
          Get.snackbar(
            'Akses Ditolak',
            'Akun ini bukan Administrator!',
            backgroundColor: Colors.orange,
            colorText: Colors.white,
            duration: const Duration(seconds: 3),
          );
        }
      } else {
        // Kalau email/password salah
        Get.snackbar(
          'Login Gagal',
          jsonResponse['message'] ?? 'Kredensial tidak valid.',
          backgroundColor: const Color(0xFFFF1655),
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Gagal terhubung ke server',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
