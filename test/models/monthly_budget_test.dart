import 'package:flutter_test/flutter_test.dart';
import 'package:spendid/models/monthly_budget.dart';

void main() {
  final sampleMap = {'id': 1, 'month': '2026-12', 'amount': 500000};
  test('fromMap creates a correct MonthlyBudget', () {
    final budget = MonthlyBudget.fromMap(sampleMap);

    expect(budget.id, 1);
    expect(budget.month, '2026-12');
    expect(budget.amount, 500000);
  });
  test('toMap produces a correct database record', () {
    const budget = MonthlyBudget(id: 1, month: '2026-12', amount: 500000);

    expect(budget.toMap(), sampleMap);
  });
  test('New budget excludes ID from its map', () {
    const budget = MonthlyBudget(month: '2027-01', amount: 600000);

    expect(budget.id, isNull);
    expect(budget.toMap().containsKey('id'), false);
  });
  test('MonthlyBudget survives round-trip conversion', () {
    final original = MonthlyBudget.fromMap(sampleMap);

    final restored = MonthlyBudget.fromMap(original.toMap());

    expect(restored.toMap(), sampleMap);
  });
}
