import 'dart:convert';
import 'package:arion_app_admin/Core/Utils/api_endpoints.dart';
import 'package:arion_app_admin/Modules/Scanner/scanner_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

// 🚀 TAMBAHIN ENUM INI BUAT PILIHAN MODE
enum ScannerMode { daily, pt }

class ScannerController extends GetxController {
  var isScanned = false.obs;
  var scannedCode = ''.obs;
  var isProcessing = false.obs;

  // 🚀 STATE BUAT NYIMPEN MODE SAAT INI (Default: Daily)
  var currentMode = ScannerMode.daily.obs;

  QRViewController? qrController;
  final box = GetStorage();

  void onQRViewCreated(QRViewController controller) {
    qrController = controller;
    controller.scannedDataStream.listen((scanData) {
      if (!isScanned.value && scanData.code != null) {
        isScanned.value = true;
        scannedCode.value = scanData.code!;

        qrController?.pauseCamera();
        processScanResult(scanData.code!);
      }
    });
  }

  void scanAgain() {
    isScanned.value = false;
    scannedCode.value = '';
    qrController?.resumeCamera();
  }

  Future<void> processScanResult(String code) async {
    isProcessing.value = true;

    // 🚀 TENTUKIN URL BERDASARKAN MODE YANG DIPILIH ADMIN
    String targetUrl = (currentMode.value == ScannerMode.daily)
        ? ApiEndpoints.scanAttendance
        : ApiEndpoints.scanPt;

    try {
      final token = box.read('token');

      final response = await http.post(
        Uri.parse(targetUrl), // URL jadi dinamis!
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode({
          // Laravel lu butuh parameter 'qr_code' buat absen, dan 'kode_qr' buat PT
          (currentMode.value == ScannerMode.daily) ? 'qr_code' : 'kode_qr':
              code,
        }),
      );

      final jsonResponse = jsonDecode(response.body);
      final result = ScanResponseModel.fromJson(jsonResponse);

      if ((response.statusCode == 200 || response.statusCode == 201) &&
          result.status == true) {
        Get.snackbar(
          "Berhasil!",
          result.message,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: const Duration(seconds: 4),
        );
      } else {
        Get.snackbar(
          "Gagal",
          result.message,
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.orange,
          colorText: Colors.white,
          duration: const Duration(seconds: 4),
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Gagal terhubung ke server",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isProcessing.value = false;
    }
  }

  @override
  void onClose() {
    qrController?.dispose();
    super.onClose();
  }
}
