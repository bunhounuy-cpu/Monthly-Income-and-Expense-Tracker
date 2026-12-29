import 'package:monthly_income_and_expense_tracker/model/budget.dart';
import 'package:monthly_income_and_expense_tracker/model/expense.dart';
import 'package:monthly_income_and_expense_tracker/model/income.dart';
import 'package:monthly_income_and_expense_tracker/service/finance_service.dart';
import 'package:test/test.dart';

void main() {
  test('adds an income with valid information', () {
    final financeService = FinanceService();

    financeService.transactionService.addTransaction(
      Income(
        title: 'Monthly allowance',
        amount: 200,
        date: DateTime(2026, 12, 3),
        category: IncomeCategory.ALLOWANCE,
      ),
    );

    expect(financeService.transactionService.incomes.length, 1);
    expect(financeService.transactionService.incomes.first.amount, 200);
  });

  test('adds an expense with valid information', () {
    final financeService = FinanceService();

    financeService.transactionService.addTransaction(
      Expense(
        title: 'Lunch',
        amount: 1.25,
        date: DateTime(2026, 12, 6),
        category: ExpenseCategory.FOOD,
      ),
    );

    expect(financeService.transactionService.expenses.length, 1);
    expect(financeService.transactionService.expenses.first.title, 'Lunch');
  });

  test('calculates the monthly balance', () {
    final financeService = FinanceService();

    financeService.transactionService.addTransaction(
      Income(
        title: 'Salary',
        amount: 300,
        date: DateTime(2026, 12, 1),
        category: IncomeCategory.SALARY,
      ),
    );
    financeService.transactionService.addTransaction(
      Expense(
        title: 'Shoes',
        amount: 10.5,
        date: DateTime(2026, 12, 4),
        category: ExpenseCategory.SHOPPING,
      ),
    );

    expect(financeService.getMonthlyBalance(year: 2026, month: 12), 289.5);
  });

  test('calculates the remaining budget', () {
    final financeService = FinanceService();

    financeService.budgetService.addBudget(
      Budget(year: 2026, month: 12, limitAmount: 150),
    );
    financeService.transactionService.addTransaction(
      Expense(
        title: 'Movie',
        amount: 3,
        date: DateTime(2026, 12, 4),
        category: ExpenseCategory.ENTERTAINMENT,
      ),
    );

    expect(financeService.getBudgetRemaining(year: 2026, month: 12), 147);
  });

  // Invalid
  test('rejects an income with zero amount', () {
    final financeService = FinanceService();

    expect(
      () => financeService.transactionService.addTransaction(
        Income(
          title: 'Salary',
          amount: 0,
          date: DateTime(2026, 12, 1),
          category: IncomeCategory.SALARY,
        ),
      ),
      throwsException,
    );
  });

  test('rejects an expense with negative amount', () {
    final financeService = FinanceService();

    expect(
      () => financeService.transactionService.addTransaction(
        Expense(
          title: 'Snack',
          amount: -2,
          date: DateTime(2026, 12, 5),
          category: ExpenseCategory.FOOD,
        ),
      ),
      throwsException,
    );
  });

  test('rejects an expense with an empty title', () {
    final financeService = FinanceService();

    expect(
      () => financeService.transactionService.addTransaction(
        Expense(
          title: '',
          amount: 10,
          date: DateTime(2026, 12, 5),
          category: ExpenseCategory.FOOD,
        ),
      ),
      throwsException,
    );
  });

  test('rejects a second budget for the same month', () {
    final financeService = FinanceService();

    financeService.budgetService.addBudget(
      Budget(year: 2026, month: 12, limitAmount: 150),
    );

    expect(
      () => financeService.budgetService.addBudget(
        Budget(year: 2026, month: 12, limitAmount: 200),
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

    financeService.transactionService.addTransaction(
      Expense(
        title: 'Transportation',
        amount: 3,
        date: DateTime(2026, 11, 30),
        category: ExpenseCategory.TRANSPORTATION,
      ),
    );
    financeService.transactionService.addTransaction(
      Expense(
        title: 'Lunch',
        amount: 1.5,
        date: DateTime(2026, 12, 1),
        category: ExpenseCategory.FOOD,
      ),
    );

    expect(financeService.totalExpense(year: 2026, month: 11), 3);
  });

  test(
    'throws an exception when getting remaining budget that does not exist',
    () {
      final financeService = FinanceService();

      expect(
        () => financeService.getBudgetRemaining(year: 2026, month: 12),
        throwsException,
      );
    },
  );
}
