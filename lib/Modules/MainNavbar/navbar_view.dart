import 'package:arion_app_admin/Modules/Dashboard/dashboard_view.dart';
import 'package:arion_app_admin/Modules/MainNavbar/navbar_controller.dart';
import 'package:arion_app_admin/Modules/Profile/profile_view.dart'; // Pastiin file ini udah lu bikin ya
import 'package:arion_app_admin/Modules/Scanner/scanner_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NavbarView extends GetView<NavbarController> {
  const NavbarView({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar halaman yang bakal ditampilin sesuai urutan tab
    final List<Widget> pages = [
      const DashboardView(),
      const ScannerView(),
      const ProfileView(),
    ];

    return Scaffold(
      // 🚀 PERBAIKAN DI SINI: Pakai IndexedStack biar state halaman (kamera/data) kesimpen!
      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: pages,
        ),
      ),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A1D2A), // Warna card premium
            border: Border(
              top: BorderSide(color: Colors.white.withOpacity(0.05), width: 1),
            ),
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            currentIndex: controller.selectedIndex.value,
            onTap: controller.changeTabIndex,
            selectedItemColor: const Color(0xFFFF1655), // Merah Arion
            unselectedItemColor: Colors.white54,
            showSelectedLabels: true,
            showUnselectedLabels: true,
            type: BottomNavigationBarType.fixed,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard_outlined),
                activeIcon: Icon(Icons.dashboard),
                label: 'Dashboard',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.qr_code_scanner),
                label: 'Scanner',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline),
                activeIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
