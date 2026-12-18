import 'package:Monthly_Income_and_Expense_Tracker/model/transaction.dart';

enum IncomeCategory { allowance, salary, freelance, business, other }

class Income extends Transaction {
  final IncomeCategory category;

  Income({
    super.id,
    required super.title,
    required super.amount,
    required super.date,
    super.note,
    required this.category,
  });
}
