import 'dart:convert';
import 'package:arion_app_admin/Core/Utils/api_endpoints.dart';
import 'package:arion_app_admin/Modules/Transaction/transaction_model.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class TransactionController extends GetxController {
  var isLoading = true.obs;
  var transactions = <TransactionData>[].obs;

  final box = GetStorage();

  @override
  void onInit() {
    super.onInit();
    fetchTransactions();
  }

  // --- FORMATTER ---
  String formatRupiah(double number) {
    final formatCurrency = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
    return formatCurrency.format(number);
  }

  String formatDate(DateTime? date) {
    if (date == null) return '-';
    // Format: 20 Jul 2026, 14:30
    return DateFormat('dd MMM yyyy, HH:mm').format(date.toLocal());
  }

  // --- HIT API ---
  Future<void> fetchTransactions() async {
    isLoading.value = true;
    try {
      final token = box.read('token');
      
      final response = await http.get(
        Uri.parse(ApiEndpoints.allTransactions),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final result = TransactionResponseModel.fromJson(jsonResponse);
        
        if (result.status) {
          transactions.assignAll(result.data);
        }
      } else if (response.statusCode == 403) {
         Get.snackbar('Akses Ditolak', 'Hanya Admin yang bisa melihat data ini.');
      }
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat data transaksi');
    } finally {
      isLoading.value = false;
    }
  }
}