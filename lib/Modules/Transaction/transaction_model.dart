class TransactionResponseModel {
  final bool status;
  final String message;
  final List<TransactionData> data;

  TransactionResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory TransactionResponseModel.fromJson(Map<String, dynamic> json) {
    return TransactionResponseModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? List<TransactionData>.from(
              json['data'].map((x) => TransactionData.fromJson(x)))
          : [],
    );
  }
}

class TransactionData {
  final int id;
  final String transactionType;
  final String title;
  final String customerName;
  final double grossAmount;
  final String status;
  final DateTime? date;

  TransactionData({
    required this.id,
    required this.transactionType,
    required this.title,
    required this.customerName,
    required this.grossAmount,
    required this.status,
    this.date,
  });

  factory TransactionData.fromJson(Map<String, dynamic> json) {
    String tempTitle = json['title'] ?? '';

    if (tempTitle.isEmpty || tempTitle == 'null') {
      tempTitle = (json['transaction_type'] == 'Personal Trainer')
          ? 'Paket PT (Default)'
          : 'Membership Gym';
    }

    return TransactionData(
      id: json['id'] ?? 0,
      transactionType: json['transaction_type'] ?? '',
      title: tempTitle, // <-- Gunakan title yang sudah diproses
      customerName: json['customer_name'] ?? 'Unknown User',
      grossAmount: (json['gross_amount'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      date: json['date'] != null ? DateTime.tryParse(json['date']) : null,
    );
  }
}
