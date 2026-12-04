import 'package:Monthly_Income_and_Expense_Tracker/model/budget.dart';

class BudgetService {
  final List<Budget> _budgets = [];

  List<Budget> get budgets => List.unmodifiable(_budgets);

  void addBudget({
    required int year,
    required int month,
    required double limitAmount,
  }) {
    _validateYearAndMonth(year: year, month: month);

    for (final budget in _budgets) {
      if (budget.year == year && budget.month == month) {
        throw Exception('A budget already exists for $year-$month.');
      }
    }

    _budgets.add(Budget(year: year, month: month, limitAmount: limitAmount));
  }

  void updateBudget({required String id, required double limitAmount}) {
    Budget? budget = _findBudgetOrNull(id);
    if (budget == null) {
      throw Exception('Budget with id "$id" was not found.');
    }

    budget.limitAmount = limitAmount;
  }

  Budget? _findBudgetOrNull(String id) {
    for (final budget in _budgets) {
      if (budget.id == id) return budget;
    }
    return null;
  }

  void _validateYearAndMonth({required int year, required int month}) {
    if (year < 1) {
      throw ArgumentError.value(year, 'year', 'Must be a positive year.');
    }
    if (month < 1 || month > 12) {
      throw ArgumentError.value(month, 'month', 'Must be between 1 and 12.');
    }
  }
}
