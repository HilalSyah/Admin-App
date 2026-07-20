import 'package:arion_app_admin/Modules/Report/report_binding.dart';
import 'package:arion_app_admin/Modules/Report/report_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

// --- IMPORT DARI MODULES (Struktur Clean Architecture) ---
import 'package:arion_app_admin/Modules/Login/login_view.dart';
import 'package:arion_app_admin/Modules/Login/login_binding.dart';

import 'package:arion_app_admin/Modules/MainNavbar/navbar_view.dart';
import 'package:arion_app_admin/Modules/MainNavbar/navbar_controller.dart';

import 'package:arion_app_admin/Modules/Dashboard/dashboard_binding.dart';
import 'package:arion_app_admin/Modules/Scanner/scanner_binding.dart';
import 'package:arion_app_admin/Modules/Profile/profile_binding.dart';

// 🚀 IMPORT MODUL TRANSAKSI
import 'package:arion_app_admin/Modules/Transaction/transaction_view.dart';
import 'package:arion_app_admin/Modules/Transaction/transaction_binding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 🚀 CEK TOKEN DI STORAGE
    final box = GetStorage();
    bool isLogin = box.hasData('token');

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Arion Gym Admin',

      // 🚀 TEMA DARK MODE PREMIUM ARION
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F1015),
        primaryColor: const Color(0xFFFF1655),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFFF1655),
          surface: Color(0xFF1A1D2A),
        ),
        useMaterial3: true,
      ),

      // 🚀 LOGIKA ARAHIN HALAMAN
      initialRoute: isLogin ? '/navbar' : '/login',

      // 🚀 DAFTAR RUTE GETX
      getPages: [
        GetPage(
            name: '/login',
            page: () => const LoginView(),
            binding: LoginBinding()),
        GetPage(
          name: '/navbar',
          page: () => const NavbarView(),
          binding: BindingsBuilder(() {
            // Inject controller utama navbar
            Get.lazyPut(() => NavbarController());

            // Inject binding anak-anaknya (Dashboard, Scanner, Profile)
            DashboardBinding().dependencies();
            ScannerBinding().dependencies();
            ProfileBinding().dependencies();
          }),
        ),

        // 🚀 RUTE HALAMAN DETAIL (TRANSAKSI)
        GetPage(
          name: '/transaction',
          page: () => const TransactionView(),
          binding: TransactionBinding(),
        ),
        GetPage(
          name: '/report',
          page: () => const ReportView(),
          binding: ReportBinding(),
        ),
      ],
    );
  }
}
