import 'package:Monthly_Income_and_Expense_Tracker/model/budget.dart';
import 'package:Monthly_Income_and_Expense_Tracker/model/expense.dart';
import 'package:Monthly_Income_and_Expense_Tracker/model/income.dart';
import 'package:Monthly_Income_and_Expense_Tracker/service/budget_service.dart';
import 'package:Monthly_Income_and_Expense_Tracker/service/expense_service.dart';
import 'package:Monthly_Income_and_Expense_Tracker/service/income_service.dart';

class FinanceService {
  final IncomeService incomeService = IncomeService();
  final ExpenseService expenseService = ExpenseService();
  final BudgetService budgetService = BudgetService();

  // get all incomes for specific month
  List<Income> getMonthlyIncomes({required int year, required int month}) {
    List<Income> monthlyIncomes = [];

    for (final income in incomeService.incomes) {
      if (income.date.year == year && income.date.month == month) {
        monthlyIncomes.add(income);
      }
    }

    return monthlyIncomes;
  }

  List<Expense> getMonthlyExpenses({required int year, required int month}) {
    List<Expense> monthlyExpenses = [];

    for (Expense expense in expenseService.expenses) {
      if (expense.date.year == year && expense.date.month == month) {
        monthlyExpenses.add(expense);
      }
    }

    return monthlyExpenses;
  }

  // calculate total income
  double totalIncome({required int year, required int month}) {
    double total = 0;
    List<Income> incomes = getMonthlyIncomes(year: year, month: month);

    for (final income in incomes) {
      total = total + income.amount;
    }

    return total;
  }

  double totalExpense({required int year, required int month}) {
    double total = 0;
    List<Expense> expenses = getMonthlyExpenses(year: year, month: month);

    for (final expense in expenses) {
      total = total + expense.amount;
    }

    return total;
  }

  // calculate monthly balance (totalIncome - totalExpense )
  double getMonthlyBalance({required int year, required int month}) {
    double income = totalIncome(year: year, month: month);

    double expense = totalExpense(year: year, month: month);

    return income - expense;
  }

  // get remaining budget (budgetLimit - totalExpense)
  double getBudgetRemaining({required int year, required int month}) {
    Budget budget = getBudget(year, month);
    double expenses = totalExpense(year: year, month: month);

    return budget.limitAmount - expenses;
  }

  // find budget for specific month
  Budget getBudget(int year, int month) {
    for (final budget in budgetService.budgets) {
      if (budget.year == year && budget.month == month) {
        return budget;
      }
    }

    throw Exception('No budget has been set for $year-$month.');
  }

  //check if budget is exceeded
  bool isBudgetExceeded({required int year, required int month}) {
    double remaining = getBudgetRemaining(year: year, month: month);

    if (remaining < 0) return true;

    return false;
  }

  // calculate suggested daily spending limit (remaining / 30)
  double dailyLimit({required int year, required int month}) {
    double remaining = getBudgetRemaining(year: year, month: month);
    double dailyAmount = remaining / 30;

    return dailyAmount;
  }

  // calculate total expenses for each category
  Map<ExpenseCategory, double> expensesByCategory({
    required int year,
    required int month,
  }) {
    Map<ExpenseCategory, double> categoryTotals = {};
    List<Expense> expenses = getMonthlyExpenses(year: year, month: month);

    for (final expense in expenses) {
      double currentTotal = categoryTotals[expense.category] ?? 0.0;
      categoryTotals[expense.category] = currentTotal + expense.amount;
    }

    return categoryTotals;
  }

  // compare expenses between two months by category
  Map<ExpenseCategory, double> compareExpenseCategories({
    required int fromYear,
    required int fromMonth,
    required int toYear,
    required int toMonth,
  }) {
    final before = expensesByCategory(year: fromYear, month: fromMonth);
    final after = expensesByCategory(year: toYear, month: toMonth);

    // Combine all unique categories from both months into one set
    final allCategories = {...before.keys, ...after.keys};
    final Map<ExpenseCategory, double> change = {};

    for (final category in allCategories) {
      final oldAmount = before[category] ?? 0.0;
      final newAmount = after[category] ?? 0.0;

      change[category] = newAmount - oldAmount;
    }

    return change;
  }

  // compare total income between two months
  double compareIncome({
    required int fromYear,
    required int fromMonth,
    required int toYear,
    required int toMonth,
  }) {
    double oldIncome = totalIncome(year: fromYear, month: fromMonth);
    double newIncome = totalIncome(year: toYear, month: toMonth);

    return newIncome - oldIncome;
  }

  // compare total expenses between two months
  double compareExpenses({
    required int fromYear,
    required int fromMonth,
    required int toYear,
    required int toMonth,
  }) {
    double oldExpense = totalExpense(year: fromYear, month: fromMonth);
    double newExpense = totalExpense(year: toYear, month: toMonth);

    return newExpense - oldExpense;
  }
}
