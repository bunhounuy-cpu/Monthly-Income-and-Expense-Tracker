import 'package:Monthly_Income_and_Expense_Tracker/model/expense.dart';

class ExpenseService {
  final List<Expense> _expenses = [];

  List<Expense> get expenses => List.unmodifiable(_expenses);

  void addExpense({
    required String title,
    required double amount,
    required DateTime date,
    String? note,
    required ExpenseCategory expenseType,
  }) {
    if (title.trim().isEmpty) throw Exception('title must not be empty.');
    if (amount <= 0) throw Exception('Amount must be bigger than 0');

    _expenses.add(
      Expense(
        title: title,
        amount: amount,
        date: date,
        note: note,
        category: expenseType,
      ),
    );
  }

  void deleteExpense({required String id}) {
    final expense = _findExpenseOrNull(id);
    if (expense == null) {
      throw Exception('expense with id "$id" was not found.');
    }

    _expenses.remove(expense);
  }

  Expense? getExpenseById(String id) => _findExpenseOrNull(id);

  Expense? _findExpenseOrNull(String id) {
    for (final expense in _expenses) {
      if (expense.id == id) {
        return expense;
      }
    }
    return null;
  }
}
