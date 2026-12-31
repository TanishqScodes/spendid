import 'package:flutter_test/flutter_test.dart';
import 'package:spendid/models/transaction_record.dart';

void main() {
  final date = DateTime(2026, 12, 30, 14, 30);

  final sampleMap = {
    'id': 1,
    'type': 'expense',
    'amount': 15000,
    'category_id': 1,
    'reason': 'Lunch',
    'date_time': '2026-12-30T14:30:00.000',
    'payment_method': 'UPI',
    'notes': 'College canteen',
  };
  test('fromMap creates a correct TransactionRecord', () {
    final transaction = TransactionRecord.fromMap(sampleMap);

    expect(transaction.id, 1);
    expect(transaction.type, 'expense');
    expect(transaction.amount, 15000);
    expect(transaction.categoryId, 1);
    expect(transaction.reason, 'Lunch');
    expect(transaction.dateTime, date);
    expect(transaction.paymentMethod, 'UPI');
    expect(transaction.notes, 'College canteen');
  });
  test('toMap produces a correct database record', () {
    final transaction = TransactionRecord(
      id: 1,
      type: 'expense',
      amount: 15000,
      categoryId: 1,
      reason: 'Lunch',
      dateTime: date,
      paymentMethod: 'UPI',
      notes: 'College canteen',
    );

    expect(transaction.toMap(), sampleMap);
  });
  test('New transaction supports missing ID and notes', () {
    final transaction = TransactionRecord(
      type: 'income',
      amount: 500000,
      categoryId: 12,
      reason: 'Salary',
      dateTime: date,
      paymentMethod: 'Bank Transfer',
    );

    final map = transaction.toMap();

    expect(transaction.id, isNull);
    expect(transaction.notes, isNull);
    expect(map.containsKey('id'), false);
    expect(map.containsKey('notes'), true);
    expect(map['notes'], isNull);
    expect(map['amount'], 500000);
  });
  test('Transaction survives round-trip conversion', () {
    final original = TransactionRecord.fromMap(sampleMap);

    final restored = TransactionRecord.fromMap(original.toMap());

    expect(restored.toMap(), sampleMap);
  });
}
