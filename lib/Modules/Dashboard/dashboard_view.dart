import 'dart:ui';
import 'package:arion_app_admin/Modules/Dashboard/dashboard_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final glowSize = size.width * 0.6;

    return Scaffold(
      backgroundColor: const Color(0xFF0F1015),
      appBar: AppBar(
        title: Text(
          'Admin Dashboard',
          style: GoogleFonts.orbitron(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1D2A),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: const Icon(Icons.notifications_none, color: Colors.white),
            ),
          )
        ],
      ),
      body: Stack(
        children: [
          // --- AMBIENT GLOW KANAN ATAS ---
          Positioned(
            top: -glowSize * 0.2,
            right: -glowSize * 0.2,
            child: Container(
              width: glowSize,
              height: glowSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFFF1655).withOpacity(0.15),
              ),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
                child: Container(color: Colors.transparent),
              ),
            ),
          ),

          // --- KONTEN UTAMA ---
          SafeArea(
            child: Obx(() {
              // Loading State
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xFFFF1655)),
                );
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Greeting ---
                    Text(
                      'Halo, ${controller.adminName.value}',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Pantau performa Arion Gym hari ini',
                      style: GoogleFonts.poppins(
                        color: Colors.white54,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 30),

                    // --- Stats Grid ---
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            title: 'Member Aktif',
                            value: controller.totalMemberAktif.value,
                            icon: Icons.group,
                            color: const Color(0xFFFF1655),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            title: 'Transaksi',
                            value: controller.totalTransaksi.value,
                            icon: Icons.receipt_long,
                            color: Colors.blueAccent,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            title: 'Income Member',
                            value: controller.pendapatanMembership.value,
                            icon: Icons.fitness_center,
                            color: Colors.orangeAccent,
                            isSmallText: true,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            title: 'Total Income',
                            value: controller.totalPendapatan.value,
                            icon: Icons.account_balance_wallet,
                            color: Colors.greenAccent,
                            isSmallText: true,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),

                    // --- Menu Admin (List) ---
                    Text(
                      'Menu Kelola',
                      style: GoogleFonts.orbitron(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _buildMenuCard(
                      title: 'Kelola Member',
                      icon: Icons.people_alt_outlined,
                      onTap: () {},
                    ),
                    // 🚀 TRANSAKSI DIPANGGIL DI SINI
                    _buildMenuCard(
                      title: 'Riwayat Transaksi',
                      icon: Icons.history_edu,
                      onTap: () => Get.toNamed('/transaction'),
                    ),
                    _buildMenuCard(
                      title: 'Laporan Keuangan',
                      icon: Icons.analytics_outlined,
                      onTap: () => Get.toNamed('/report'),
                    ),
                    _buildMenuCard(
                      title: 'Pengaturan Gym',
                      icon: Icons.settings_outlined,
                      onTap: () {},
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // --- WIDGET BANTUAN UI ---
  Widget _buildStatCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    bool isSmallText = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D2A),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: GoogleFonts.poppins(color: Colors.white60, fontSize: 13),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: GoogleFonts.orbitron(
                color: Colors.white,
                fontSize: isSmallText ? 18 : 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
        decoration: BoxDecoration(
          color: const Color(0xFF1A1D2A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.05)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF262835),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(Icons.arrow_forward_ios,
                color: Colors.white38, size: 16),
          ],
        ),
      ),
    );
  }
}
