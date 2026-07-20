class DashboardResponseModel {
  final bool status;
  final String message;
  final DashboardData? data;

  DashboardResponseModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory DashboardResponseModel.fromJson(Map<String, dynamic> json) {
    return DashboardResponseModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? DashboardData.fromJson(json['data']) : null,
    );
  }
}

class DashboardData {
  final DashboardSummary ringkasan;
  final List<ChartData> grafikPendapatan;

  DashboardData({
    required this.ringkasan,
    required this.grafikPendapatan,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      ringkasan: DashboardSummary.fromJson(json['ringkasan'] ?? {}),
      grafikPendapatan: json['grafik_pendapatan'] != null
          ? List<ChartData>.from(
              json['grafik_pendapatan'].map((x) => ChartData.fromJson(x)))
          : [],
    );
  }
}

class DashboardSummary {
  final double totalPendapatan;
  final double pendapatanMembership;
  final double pendapatanPt;
  final int totalTransaksi;
  final int totalMemberAktif;

  DashboardSummary({
    required this.totalPendapatan,
    required this.pendapatanMembership,
    required this.pendapatanPt,
    required this.totalTransaksi,
    required this.totalMemberAktif,
  });

  factory DashboardSummary.fromJson(Map<String, dynamic> json) {
    return DashboardSummary(
      totalPendapatan: (json['total_pendapatan'] ?? 0).toDouble(),
      pendapatanMembership: (json['pendapatan_membership'] ?? 0).toDouble(),
      pendapatanPt: (json['pendapatan_pt'] ?? 0).toDouble(),
      totalTransaksi: json['total_transaksi'] ?? 0,
      totalMemberAktif: json['total_member_aktif'] ?? 0,
    );
  }
}

class ChartData {
  final String bulan;
  final double pendapatan;

  ChartData({
    required this.bulan,
    required this.pendapatan,
  });

  factory ChartData.fromJson(Map<String, dynamic> json) {
    return ChartData(
      bulan: json['bulan'] ?? '',
      pendapatan: (json['pendapatan'] ?? 0).toDouble(),
    );
  }
}
