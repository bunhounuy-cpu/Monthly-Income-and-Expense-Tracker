import 'package:Monthly_Income_and_Expense_Tracker/model/transaction.dart';

enum ExpenseCategory {
  food,
  rent,
  transportation,
  shopping,
  education,
  bills,
  entertainment,
  other,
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
