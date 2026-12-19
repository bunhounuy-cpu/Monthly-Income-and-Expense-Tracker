import 'package:monthly_income_and_expense_tracker/model/transaction.dart';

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
