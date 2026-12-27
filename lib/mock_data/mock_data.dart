import 'package:monthly_income_and_expense_tracker/model/budget.dart';
import 'package:monthly_income_and_expense_tracker/model/expense.dart';
import 'package:monthly_income_and_expense_tracker/model/income.dart';
import 'package:monthly_income_and_expense_tracker/model/transaction.dart';
import 'package:monthly_income_and_expense_tracker/service/finance_service.dart';

List<Transaction> createMockTransactions() {
  final now = DateTime.now();
  final thisYear = now.year;
  final thisMonth = now.month;
  final prevMonthDate = DateTime(thisYear, thisMonth - 1);

  return [
    Income(
      title: 'Monthly allowance',
      amount: 200.00,
      date: DateTime(thisYear, thisMonth, 1),
      category: IncomeCategory.ALLOWANCE,
      note: 'from mom',
    ),
    Income(
      title: 'Freelance Poster',
      amount: 5.00,
      date: DateTime(thisYear, thisMonth, 15),
      category: IncomeCategory.FREELANCE,
    ),

    Expense(
      title: 'Room Rent',
      amount: 80.00,
      date: DateTime(thisYear, thisMonth, 1),
      category: ExpenseCategory.RENT,
    ),
    Expense(
      title: 'Electricity & Internet',
      amount: 15.00,
      date: DateTime(thisYear, thisMonth, 5),
      category: ExpenseCategory.BILLS,
    ),
    Expense(
      title: 'Supermarket Groceries',
      amount: 10.00,
      date: DateTime(thisYear, thisMonth, 8),
      category: ExpenseCategory.FOOD,
    ),

    Expense(
      title: 'Movie',
      amount: 3.00,
      date: DateTime(thisYear, thisMonth, 15),
      category: ExpenseCategory.ENTERTAINMENT,
    ),

    Expense(
      title: 'Gasoline',
      amount: 2.00,
      date: now,
      category: ExpenseCategory.TRANSPORTATION,
      note: 'Moto',
    ),
    Expense(
      title: 'Lunch',
      amount: 1.50,
      date: now,
      category: ExpenseCategory.FOOD,
    ),

    // Previous month - Incomes & Expenses
    Income(
      title: 'Monthly allowance',
      amount: 200.00,
      date: DateTime(prevMonthDate.year, prevMonthDate.month, 1),
      category: IncomeCategory.ALLOWANCE,
    ),

    Expense(
      title: 'Room Rent',
      amount: 80.00,
      date: DateTime(prevMonthDate.year, prevMonthDate.month, 2),
      category: ExpenseCategory.RENT,
    ),
    Expense(
      title: 'Groceries',
      amount: 50.00,
      date: DateTime(prevMonthDate.year, prevMonthDate.month, 9),
      category: ExpenseCategory.FOOD,
    ),
    Expense(
      title: 'Gas & Commute',
      amount: 20.00,
      date: DateTime(prevMonthDate.year, prevMonthDate.month, 16),
      category: ExpenseCategory.TRANSPORTATION,
    ),
    Expense(
      title: 'Clothing',
      amount: 20.00,
      date: DateTime(prevMonthDate.year, prevMonthDate.month, 20),
      category: ExpenseCategory.SHOPPING,
    ),
  ];
}

List<Budget> createMockBudgets() {
  final now = DateTime.now();
  final prevMonthDate = DateTime(now.year, now.month - 1);

  return [
    Budget(year: now.year, month: now.month, limitAmount: 150.00),
    Budget(
      year: prevMonthDate.year,
      month: prevMonthDate.month,
      limitAmount: 150.00,
    ),
  ];
}

void loadMockData(FinanceService financeService) {
  for (final transaction in createMockTransactions()) {
    financeService.transactionService.addTransaction(transaction);
  }
  for (final budget in createMockBudgets()) {
    financeService.budgetService.addBudget(budget);
  }
}
