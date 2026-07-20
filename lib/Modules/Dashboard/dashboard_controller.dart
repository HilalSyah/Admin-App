import 'dart:convert';
import 'package:arion_app_admin/Core/Utils/api_endpoints.dart';
import 'package:arion_app_admin/Modules/Dashboard/dashboard_model.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

class DashboardController extends GetxController {
  // Loading state
  var isLoading = true.obs;

  // Data dinamis dari API
  var totalMemberAktif = '0'.obs;
  var totalTransaksi = '0'.obs;
  var totalPendapatan = 'Rp 0'.obs;
  var pendapatanMembership = 'Rp 0'.obs;

  // Nama admin yang login
  var adminName = 'Admin'.obs;

  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    // Ambil nama admin dari memori pas login
    adminName.value = box.read('admin_name') ?? 'Admin Gym';
    fetchDashboardData();
  }

  // --- FORMATTER ---
  String formatRupiah(double number) {
    String numStr = number.toStringAsFixed(0);
    String result = '';
    int count = 0;
    for (int i = numStr.length - 1; i >= 0; i--) {
      if (count != 0 && count % 3 == 0) {
        result = '.$result';
      }
      result = numStr[i] + result;
      count++;
    }
    return 'Rp $result';
  }

  // --- HIT API DENGAN MODEL ---
  Future<void> fetchDashboardData() async {
    isLoading.value = true;

    try {
      final token = box.read('token');

      final response = await http.get(
        Uri.parse(ApiEndpoints.dataPenjualan),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        // 🚀 PARSING JSON KE MODEL
        final dashboardData = DashboardResponseModel.fromJson(jsonResponse);

        if (dashboardData.status && dashboardData.data != null) {
          final ringkasan = dashboardData.data!.ringkasan;

          // Masukin data dari Model ke variabel UI
          totalMemberAktif.value = ringkasan.totalMemberAktif.toString();
          totalTransaksi.value = ringkasan.totalTransaksi.toString();

          totalPendapatan.value = formatRupiah(ringkasan.totalPendapatan);
          pendapatanMembership.value =
              formatRupiah(ringkasan.pendapatanMembership);

          // Nanti kalau butuh nampilin grafik chart,
          // datanya udah siap di: dashboardData.data!.grafikPendapatan
        }
      } else if (response.statusCode == 403) {
        Get.snackbar('Akses Ditolak', 'Sesi habis atau bukan Admin.',
            snackPosition: SnackPosition.TOP);
      }
    } catch (e) {
      Get.snackbar('Error Jaringan', 'Gagal terhubung ke server',
          snackPosition: SnackPosition.TOP);
    } finally {
      isLoading.value = false;
    }
  }
}
