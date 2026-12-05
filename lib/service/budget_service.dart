import 'package:Monthly_Income_and_Expense_Tracker/model/budget.dart';

class BudgetService {
  final List<Budget> _budgets = [];

  List<Budget> get budgets => List.unmodifiable(_budgets);

  void addBudget({
    required int year,
    required int month,
    required double limitAmount,
  }) {
    for (final budget in _budgets) {
      if (budget.year == year && budget.month == month) {
        throw Exception('A budget already exists for $year-$month.');
      }
    }

    if (limitAmount <= 0) throw Exception('Amount must be bigger than 0');

    _budgets.add(Budget(year: year, month: month, limitAmount: limitAmount));
  }

  void updateBudget({required String id, required double limitAmount}) {
    Budget? budget = _findBudgetOrNull(id);
    if (budget == null) {
      throw Exception('Budget with id "$id" was not found.');
    }

    budget.limitAmount = limitAmount;
  }

  void deleteBudget({required String id}) {
    Budget? budget = _findBudgetOrNull(id);
    if (budget == null) {
      throw Exception('Budget with id "$id" was not found.');
    }
    _budgets.remove(budget);
  }

  Budget? _findBudgetOrNull(String id) {
    for (final budget in _budgets) {
      if (budget.id == id) return budget;
    }
    return null;
  }
}
