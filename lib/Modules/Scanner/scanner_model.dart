class ScanResponseModel {
  final bool status;
  final String message;
  final dynamic data;

  ScanResponseModel({
    required this.status,
    required this.message,
    this.data,
  });

  factory ScanResponseModel.fromJson(Map<String, dynamic> json) {
    return ScanResponseModel(
      status: json['status'] ?? false,
      message: json['message'] ?? 'Terjadi kesalahan pada server',
      data: json['data'],
    );
  }
}
