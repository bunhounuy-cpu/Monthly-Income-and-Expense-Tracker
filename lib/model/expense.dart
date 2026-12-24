import 'package:monthly_income_and_expense_tracker/model/transaction.dart';

enum ExpenseCategory {
  FOOD,
  RENT,
  TRANSPORTATION,
  SHOPPING,
  EDUCATION,
  BILLS,
  ENTERTAINMENT,
  OTHER,
}

class Expense extends Transaction {
  final ExpenseCategory category;

  Expense({
    super.id,
    required super.title,
    required super.amount,
    required super.date,
    super.note,
    required this.category,
  });
}
