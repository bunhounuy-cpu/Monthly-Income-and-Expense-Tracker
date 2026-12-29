import 'package:monthly_income_and_expense_tracker/model/budget.dart';
import 'package:monthly_income_and_expense_tracker/model/expense.dart';
import 'package:monthly_income_and_expense_tracker/model/transaction.dart';
import 'package:monthly_income_and_expense_tracker/service/transaction_service.dart';
import 'package:monthly_income_and_expense_tracker/model/income.dart';
import 'package:monthly_income_and_expense_tracker/service/budget_service.dart';

class FinanceService {
  final TransactionService transactionService = TransactionService();
  final BudgetService budgetService = BudgetService();

  List<Transaction> getMonthlyTransactions({
    required int year,
    required int month,
  }) {
    List<Transaction> monthlyTransactions = [];

    for (final transaction in transactionService.transactions) {
      if (transaction.date.year == year && transaction.date.month == month) {
        monthlyTransactions.add(transaction);
      }
    }

    return monthlyTransactions;
  }

  // get all incomes for specific month
  List<Income> getMonthlyIncomes({required int year, required int month}) {
    List<Income> monthlyIncomes = [];

    for (final income in transactionService.incomes) {
      if (income.date.year == year && income.date.month == month) {
        monthlyIncomes.add(income);
      }
    }

    return monthlyIncomes;
  }

  List<Expense> getMonthlyExpenses({required int year, required int month}) {
    List<Expense> monthlyExpenses = [];

    for (Expense expense in transactionService.expenses) {
      if (expense.date.year == year && expense.date.month == month) {
        monthlyExpenses.add(expense);
      }
    }

    return monthlyExpenses;
  }

  List<Expense> getTodayExpenses() {
    final now = DateTime.now();
    List<Expense> todayExpenses = [];

    for (final expense in transactionService.expenses) {
      if (expense.date.year == now.year &&
          expense.date.month == now.month &&
          expense.date.day == now.day) {
        todayExpenses.add(expense);
      }
    }

    return todayExpenses;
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
    Budget budget = getBudget(year: year, month: month);
    double expenses = totalExpense(year: year, month: month);

    return budget.limitAmount - expenses;
  }

  // find budget for specific month
  Budget getBudget({required int year, required int month}) {
    for (final budget in budgetService.budgets) {
      if (budget.year == year && budget.month == month) {
        return budget;
      }
    }

    throw Exception('No budget has been set for $year-$month.');
  }

  Budget? getMonthlyBudget({required int year, required int month}) {
    for (final budget in budgetService.budgets) {
      if (budget.year == year && budget.month == month) {
        return budget;
      }
    }

    return null;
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
}
