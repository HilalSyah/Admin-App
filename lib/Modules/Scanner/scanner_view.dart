import 'package:arion_app_admin/Modules/Scanner/scanner_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

class ScannerView extends GetView<ScannerController> {
  const ScannerView({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

    return Scaffold(
      backgroundColor: const Color(0xFF0F1015),
      appBar: AppBar(
        title: Text(
          'Pemindai QR',
          style: GoogleFonts.orbitron(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // --- KAMERA QR ---
          QRView(
            key: qrKey,
            onQRViewCreated: controller.onQRViewCreated,
          ),

          // --- OVERLAY KOTAK SCAN ---
          Obx(() {
            if (!controller.isScanned.value) {
              return const _ScannerOverlay();
            }
            return const SizedBox.shrink();
          }),

          // 🚀 --- TOMBOL PILIHAN MODE (DAILY / PT) ---
          Obx(() {
            if (!controller.isScanned.value) {
              return Positioned(
                top: 20,
                left: 20,
                right: 20,
                child: SegmentedButton<ScannerMode>(
                  style: SegmentedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A1D2A).withOpacity(0.8),
                    selectedBackgroundColor: const Color(0xFFFF1655),
                    selectedForegroundColor: Colors.white,
                    foregroundColor: Colors.white54,
                    side: BorderSide(color: Colors.white.withOpacity(0.1)),
                  ),
                  segments: const [
                    ButtonSegment(
                      value: ScannerMode.daily,
                      label: Text('Absen Harian'),
                      icon: Icon(Icons.fitness_center),
                    ),
                    ButtonSegment(
                      value: ScannerMode.pt,
                      label: Text('Sesi PT'),
                      icon: Icon(Icons.timer),
                    ),
                  ],
                  selected: {controller.currentMode.value},
                  onSelectionChanged: (Set<ScannerMode> newSelection) {
                    controller.currentMode.value = newSelection.first;
                  },
                ),
              );
            }
            return const SizedBox.shrink();
          }),

          // --- HASIL SCAN & LOADING ---
          Obx(() {
            if (controller.isScanned.value) {
              return Center(
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.8,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A1D2A),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white.withOpacity(0.05)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.5),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        controller.isProcessing.value
                            ? Icons.hourglass_empty
                            : Icons.check_circle_outline,
                        color: const Color(0xFFFF1655),
                        size: 64,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        controller.isProcessing.value
                            ? 'Memproses Data...'
                            : 'Scan Selesai',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        controller.scannedCode.value,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.orbitron(
                          fontSize: 14,
                          color: Colors.white70,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (!controller.isProcessing.value)
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: controller.scanAgain,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFF1655),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'Scan Lagi',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}

// --- WIDGET OVERLAY KOTAK MERAH ---
class _ScannerOverlay extends StatelessWidget {
  const _ScannerOverlay();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(color: Colors.black.withOpacity(0.6)),
        Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: 90),
            child: Text(
              'Arahkan QR Code ke dalam kotak',
              style: GoogleFonts.poppins(
                color: Colors.white70,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        Center(
          child: SizedBox(
            width: 250,
            height: 250,
            child: Stack(
              alignment: Alignment.center,
              children: [
                _buildCorner(Alignment.topLeft),
                _buildCorner(Alignment.topRight),
                _buildCorner(Alignment.bottomLeft),
                _buildCorner(Alignment.bottomRight),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(color: Colors.white12, width: 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCorner(Alignment alignment) {
    double? top, bottom, left, right;
    const double length = 40;
    const double strokeWidth = 4;
    const Color color = Color(0xFFFF1655);

    if (alignment == Alignment.topLeft) {
      top = 0;
      left = 0;
    } else if (alignment == Alignment.topRight) {
      top = 0;
      right = 0;
    } else if (alignment == Alignment.bottomLeft) {
      bottom = 0;
      left = 0;
    } else if (alignment == Alignment.bottomRight) {
      bottom = 0;
      right = 0;
    }

    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        width: length,
        height: length,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: alignment == Alignment.topLeft
                ? const Radius.circular(12)
                : Radius.zero,
            topRight: alignment == Alignment.topRight
                ? const Radius.circular(12)
                : Radius.zero,
            bottomLeft: alignment == Alignment.bottomLeft
                ? const Radius.circular(12)
                : Radius.zero,
            bottomRight: alignment == Alignment.bottomRight
                ? const Radius.circular(12)
                : Radius.zero,
          ),
          border: Border(
            top: (top == 0)
                ? const BorderSide(color: color, width: strokeWidth)
                : BorderSide.none,
            bottom: (bottom == 0)
                ? const BorderSide(color: color, width: strokeWidth)
                : BorderSide.none,
            left: (left == 0)
                ? const BorderSide(color: color, width: strokeWidth)
                : BorderSide.none,
            right: (right == 0)
                ? const BorderSide(color: color, width: strokeWidth)
                : BorderSide.none,
          ),
        ),
      ),
    );
  }
}
