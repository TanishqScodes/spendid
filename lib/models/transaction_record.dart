class TransactionRecord {
  final int? id;
  final String type;
  final int amount;
  final int categoryId;
  final String reason;
  final DateTime dateTime;
  final String paymentMethod;
  final String? notes;

  const TransactionRecord({
    this.id,
    required this.type,
    required this.amount,
    required this.categoryId,
    required this.reason,
    required this.dateTime,
    required this.paymentMethod,
    this.notes,
  });
  factory TransactionRecord.fromMap(Map<String, dynamic> map) {
    return TransactionRecord(
      id: map['id'] as int?,
      type: map['type'] as String,
      amount: map['amount'] as int,
      categoryId: map['category_id'] as int,
      reason: map['reason'] as String,
      dateTime: DateTime.parse(map['date_time'] as String),
      paymentMethod: map['payment_method'] as String,
      notes: map['notes'] as String?,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'type': type,
      'amount': amount,
      'category_id': categoryId,
      'reason': reason,
      'date_time': dateTime.toIso8601String(),
      'payment_method': paymentMethod,
      'notes': notes,
    };
  }
}
