import 'package:Monthly_Income_and_Expense_Tracker/model/expense.dart';
import 'package:Monthly_Income_and_Expense_Tracker/model/income.dart';
import 'package:Monthly_Income_and_Expense_Tracker/service/finance_service.dart';
import 'package:test/test.dart';

void main() {
  test('adds an income with valid information', () {
    final financeService = FinanceService();

    financeService.incomeService.addIncome(
      title: 'Monthly allowance',
      amount: 200,
      date: DateTime(2026, 12, 3),
      incomeType: IncomeCategory.allowance,
    );

    expect(financeService.incomeService.incomes.length, 1);
    expect(financeService.incomeService.incomes.first.amount, 200);
  });

  test('adds an expense with valid information', () {
    final financeService = FinanceService();

    financeService.expenseService.addExpense(
      title: 'Lunch',
      amount: 1.25,
      date: DateTime(2026, 12, 6),
      expenseType: ExpenseCategory.food,
    );

    expect(financeService.expenseService.expenses.length, 1);
    expect(financeService.expenseService.expenses.first.title, 'Lunch');
  });

  test('calculates the monthly balance', () {
    final financeService = FinanceService();

    financeService.incomeService.addIncome(
      title: 'Salary',
      amount: 300,
      date: DateTime(2026, 12, 1),
      incomeType: IncomeCategory.salary,
    );
    financeService.expenseService.addExpense(
      title: 'Shoes',
      amount: 10.5,
      date: DateTime(2026, 12, 4),
      expenseType: ExpenseCategory.shopping,
    );

    expect(financeService.getMonthlyBalance(year: 2026, month: 12), 289.5);
  });

  test('calculates the remaining budget', () {
    final financeService = FinanceService();

    financeService.budgetService.addBudget(
      year: 2026,
      month: 12,
      limitAmount: 150,
    );
    financeService.expenseService.addExpense(
      title: 'Movie',
      amount: 3,
      date: DateTime(2026, 12, 4),
      expenseType: ExpenseCategory.entertainment,
    );

    expect(financeService.getBudgetRemaining(year: 2026, month: 12), 147);
  });

  // Invalid
  test('rejects an income with zero amount', () {
    final financeService = FinanceService();

    expect(
      () => financeService.incomeService.addIncome(
        title: 'Salary',
        amount: 0,
        date: DateTime(2026, 12, 1),
        incomeType: IncomeCategory.salary,
      ),
      throwsException,
    );
  });

  test('rejects an expense with negative amount', () {
    final financeService = FinanceService();

    expect(
      () => financeService.expenseService.addExpense(
        title: 'Snack',
        amount: -2,
        date: DateTime(2026, 12, 5),
        expenseType: ExpenseCategory.food,
      ),
      throwsException,
    );
  });

  test('rejects an expense with an empty title', () {
    final financeService = FinanceService();

    expect(
      () => financeService.expenseService.addExpense(
        title: '',
        amount: 10,
        date: DateTime(2026, 12, 5),
        expenseType: ExpenseCategory.food,
      ),
      throwsException,
    );
  });

  test('rejects a second budget for the same month', () {
    final financeService = FinanceService();

    financeService.budgetService.addBudget(
      year: 2026,
      month: 12,
      limitAmount: 150,
    );

    expect(
      () => financeService.budgetService.addBudget(
        year: 2026,
        month: 12,
        limitAmount: 200,
      ),
      throwsException,
    );
  });

  // Boundary
  test('total income is zero when there are no records', () {
    final financeService = FinanceService();

    expect(financeService.totalIncome(year: 2026, month: 12), 0);
  });

  test('counts only expenses in the selected month', () {
    final financeService = FinanceService();

    financeService.expenseService.addExpense(
      title: 'Transportation',
      amount: 3,
      date: DateTime(2026, 11, 30),
      expenseType: ExpenseCategory.transportation,
    );
    financeService.expenseService.addExpense(
      title: 'Lunch',
      amount: 1.5,
      date: DateTime(2026, 12, 1),
      expenseType: ExpenseCategory.food,
    );

    expect(financeService.totalExpense(year: 2026, month: 11), 3);
  });

  test('budget is not exceeded when spending equals the limit', () {
    final financeService = FinanceService();

    financeService.budgetService.addBudget(
      year: 2026,
      month: 12,
      limitAmount: 150,
    );
    financeService.expenseService.addExpense(
      title: 'Laptop',
      amount: 150,
      date: DateTime(2026, 12, 30),
      expenseType: ExpenseCategory.other,
    );

    expect(financeService.isBudgetExceeded(year: 2026, month: 12), false);
  });

  test('budget is exceeded when spending is over the limit', () {
    final financeService = FinanceService();

    financeService.budgetService.addBudget(
      year: 2026,
      month: 12,
      limitAmount: 100,
    );
    financeService.expenseService.addExpense(
      title: 'Trip (Siem Reap)',
      amount: 150,
      date: DateTime(2026, 12, 30),
      expenseType: ExpenseCategory.other,
    );

    expect(financeService.isBudgetExceeded(year: 2026, month: 12), true);
  });
}
