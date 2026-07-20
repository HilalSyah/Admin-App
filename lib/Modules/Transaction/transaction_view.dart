import 'package:arion_app_admin/Modules/Transaction/transaction_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class TransactionView extends GetView<TransactionController> {
  const TransactionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F1015),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1D2A),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'Riwayat Transaksi',
          style: GoogleFonts.orbitron(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFFFF1655)),
          );
        }

        if (controller.transactions.isEmpty) {
          return Center(
            child: Text(
              'Belum ada transaksi.',
              style: GoogleFonts.poppins(color: Colors.white54),
            ),
          );
        }

        return RefreshIndicator(
          color: const Color(0xFFFF1655),
          backgroundColor: const Color(0xFF1A1D2A),
          onRefresh: controller.fetchTransactions,
          child: ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: controller.transactions.length,
            itemBuilder: (context, index) {
              final trx = controller.transactions[index];
              final isMembership =
                  trx.transactionType.toLowerCase() == 'membership';

              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A1D2A),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white.withOpacity(0.05)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- ICON ---
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isMembership
                            ? Colors.orangeAccent.withOpacity(0.15)
                            : Colors.blueAccent.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        isMembership ? Icons.card_membership : Icons.sports,
                        color: isMembership
                            ? Colors.orangeAccent
                            : Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(width: 16),

                    // --- DETAIL ---
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            trx.title,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Oleh: ${trx.customerName}',
                            style: GoogleFonts.poppins(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            controller.formatDate(trx.date),
                            style: GoogleFonts.poppins(
                              color: Colors.white38,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // --- HARGA & STATUS ---
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          controller.formatRupiah(trx.grossAmount),
                          style: GoogleFonts.orbitron(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildStatusChip(trx.status),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }),
    );
  }

  // --- WIDGET CHIP STATUS ---
  Widget _buildStatusChip(String status) {
    final isSuccess = status.toLowerCase() == 'success' ||
        status.toLowerCase() == 'settlement';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isSuccess
            ? Colors.green.withOpacity(0.2)
            : Colors.orange.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isSuccess
              ? Colors.green.withOpacity(0.5)
              : Colors.orange.withOpacity(0.5),
        ),
      ),
      child: Text(
        isSuccess ? 'Lunas' : 'Pending',
        style: GoogleFonts.poppins(
          color: isSuccess ? Colors.greenAccent : Colors.orangeAccent,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
