import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:arion_app_admin/Core/Utils/api_endpoints.dart';

class ProfileController extends GetxController {
  var isLoading = true.obs;

  // Data profil
  var adminName = 'Admin Gym'.obs;
  var adminRole = 'Administrator'.obs;
  var adminEmail = 'admin@ariongym.com'.obs;
  var adminPhone = '-'.obs;
  var avatarUrl = 'https://i.pravatar.cc/300'.obs;

  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    fetchUserProfile();
  }

  Future<void> fetchUserProfile() async {
    isLoading.value = true;
    try {
      final token = box.read('token');
      final response = await http.get(
        Uri.parse(ApiEndpoints
            .userProfile), // Pastikan udah ada di api_endpoints.dart
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final userData = jsonResponse['data'];

        adminName.value = userData['name'] ?? userData['username'] ?? 'Admin';
        adminEmail.value = userData['email'] ?? '';
        adminRole.value =
            (userData['role'] ?? 'Administrator').toString().capitalizeFirst ??
                'Administrator';
        adminPhone.value = userData['phone'] ?? '-';

        if (userData['avatar'] != null &&
            userData['avatar'].toString().isNotEmpty) {
          avatarUrl.value = userData['avatar'];
        }
      }
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat data profil');
    } finally {
      isLoading.value = false;
    }
  }

  void logout() {
    // 1. Hapus semua data sesi (termasuk token)
    box.erase();

    // 2. Arahkan kembali ke halaman Login dan hapus riwayat navigasi
    Get.offAllNamed('/login');

    // 3. Tampilkan pesan sukses
    Get.snackbar(
      'Logout Berhasil',
      'Sesi admin telah diakhiri.',
      backgroundColor: const Color(0xFF1A1D2A),
      colorText: Colors.white,
    );
  }
}
