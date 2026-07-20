import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:arion_app_admin/Core/Utils/api_endpoints.dart';
import 'package:arion_app_admin/Modules/Report/report_model.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;

class ReportController extends GetxController {
  var isLoading = true.obs;
  var reportList = <ReportData>[].obs;

  // Variabel buat nampung angka paling atas
  var totalKeseluruhan = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    fetchReportData();
  }

  // --- FORMATTER ---
  String formatRupiah(double number) {
    final formatCurrency =
        NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    return formatCurrency.format(number);
  }

  // --- HIT API ---
  Future<void> fetchReportData() async {
    isLoading.value = true;
    try {
      final token = GetStorage().read('token');

      // Tembak API Data Penjualan
      final response = await http.get(
        Uri.parse(ApiEndpoints.dataPenjualan),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);

        if (jsonResponse['status'] == true && jsonResponse['data'] != null) {
          final dataApi = jsonResponse['data'];

          // 1. Ambil Grand Total dari Ringkasan
          totalKeseluruhan.value =
              (dataApi['ringkasan']['total_pendapatan'] ?? 0).toDouble();

          // 2. Mapping array grafik_pendapatan ke Model Flutter
          final chartArray = dataApi['grafik_pendapatan'] as List;

          var mappedData = chartArray.map((e) {
            return ReportData(
              bulan: e['bulan'] ?? '-',
              // Di backend lu bagian array ini belum dipecah, jadi kita set 0 dulu ya
              pendapatanMembership: 0,
              pendapatanPt: 0,
              totalPendapatan: (e['pendapatan'] ?? 0).toDouble(),
            );
          }).toList();

          // Masukin ke variabel list biar dibaca sama UI
          reportList.assignAll(mappedData);
        }
      } else if (response.statusCode == 403) {
        Get.snackbar(
          'Akses Ditolak',
          'Hanya Admin yang bisa melihat ini.',
          backgroundColor: const Color(0xFFFF1655),
          colorText: const Color(0xFFFFFFFF),
        );
      } else {
        Get.snackbar('Error', 'Gagal memuat data dari server');
      }
    } catch (e) {
      Get.snackbar('Error Jaringan', 'Periksa koneksi internet Anda');
    } finally {
      isLoading.value = false;
    }
  }
}
