class MonthlyBudget {
  final int? id;
  final String month;
  final int amount;

  const MonthlyBudget({this.id, required this.month, required this.amount});
  factory MonthlyBudget.fromMap(Map<String, dynamic> map) {
    return MonthlyBudget(
      id: map['id'] as int?,
      month: map['month'] as String,
      amount: map['amount'] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {if (id != null) 'id': id, 'month': month, 'amount': amount};
  }
}
