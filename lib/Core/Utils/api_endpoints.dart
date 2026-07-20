class ApiEndpoints {
  static const String baseUrl =
      'https://c336-157-20-207-203.ngrok-free.app/api';
  // --- AUTH ---
  static const String login = '$baseUrl/auth/login';

  // --- SCANNER ---
  static const String scanAttendance = '$baseUrl/attendance/scan-qr';
  static const String scanPt = '$baseUrl/pt-booking/scan-qr';

  // --- DASHBOARD & DATA ---
  static const String dataPenjualan = '$baseUrl/data-penjualan';
  static const String allTransactions = '$baseUrl/admin/all-transactions';

  // --- USER MANAGEMENT ---
  static const String users = '$baseUrl/user';

  static const String userProfile = '$baseUrl/user-profile';
}
