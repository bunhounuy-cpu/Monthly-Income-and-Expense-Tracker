import 'package:monthly_income_and_expense_tracker/model/budget.dart';

class BudgetService {
  final List<Budget> _budgets = [];

  List<Budget> get budgets => List.unmodifiable(_budgets);

  void addBudget(Budget budget) {
    for (final existing in _budgets) {
      if (existing.year == budget.year && existing.month == budget.month) {
        throw Exception(
          'A budget already exists for ${budget.year}-${budget.month}.',
        );
      }
    }

    if (budget.limitAmount <= 0) {
      throw Exception('Amount must be bigger than 0');
    }

    _budgets.add(budget);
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
