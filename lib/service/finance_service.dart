import 'package:money_management/model/income.dart';

class FinanceService {
  List<Income> getMonthlyIncomes() {}

  List<Expense> getMonthlyExpenses() {}

  double totalIncome() {}

  double totalExpense() {}

  double getMonthlyBalance() {}

  double getBudgetRemaining() {}

  bool isBudgetExceeded() {}

  double dailyLimit() {}

  Map<ExpenseCategory, double> expensesByCategory() {}

  Map<ExpenseCategory, double> compareExpenseCategories() {}

  double compareIncome() {}

  double compareExpenses() {}
}
