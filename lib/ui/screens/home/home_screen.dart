import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/model/budget.dart';
import 'package:monthly_income_and_expense_tracker/model/expense.dart';
import 'package:monthly_income_and_expense_tracker/model/transaction.dart';
import 'package:monthly_income_and_expense_tracker/service/finance_service.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/budget/form/budget_form.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/budget/budget_card.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/transactions/button/add_transaction_button.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/transactions/form/transaction_form.dart';
import 'package:monthly_income_and_expense_tracker/ui/widgets/month_card.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/home/total_amount_card.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';
import 'package:monthly_income_and_expense_tracker/ui/widgets/transaction_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.financeService});

  final FinanceService financeService;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  DateTime curMonth = DateTime(DateTime.now().year, DateTime.now().month);

  double get totalIncome => widget.financeService.totalIncome(
    year: curMonth.year,
    month: curMonth.month,
  );

  double get totalExpense => widget.financeService.totalExpense(
    year: curMonth.year,
    month: curMonth.month,
  );

  Budget? get currentBudget {
    for (final budget in widget.financeService.budgetService.budgets) {
      if (budget.year == curMonth.year && budget.month == curMonth.month) {
        return budget;
      }
    }
    return null;
  }

  List<Expense> get todayExpenses => widget.financeService.getTodayExpenses();

  void setBudget() async {
    final existing = currentBudget;
    final result = await showDialog(
      context: context,
      builder: (_) => BudgetForm(initialAmount: existing?.limitAmount),
    );

    if (result == null) return;

    setState(() {
      if (existing != null) {
        widget.financeService.budgetService.updateBudget(
          id: existing.id,
          limitAmount: result,
        );
      } else {
        widget.financeService.budgetService.addBudget(
          Budget(
            year: curMonth.year,
            month: curMonth.month,
            limitAmount: result,
          ),
        );
      }
    });
  }

  void deleteBudget(String id) {
    setState(() {
      widget.financeService.budgetService.deleteBudget(id: id);
    });
  }

  void onAddTransaction() async {
    final type = await showDialog<TransactionType>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add Transaction'),
        content: Row(
          children: [
            Expanded(
              child: AddTransactionButton(
                type: TransactionType.income,
                onPressed: () => Navigator.pop(context, TransactionType.income),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: AddTransactionButton(
                type: TransactionType.expense,
                onPressed: () =>
                    Navigator.pop(context, TransactionType.expense),
              ),
            ),
          ],
        ),
      ),
    );

    if (type == null || !mounted) return;

    final result = await showModalBottomSheet<Transaction>(
      context: context,
      builder: (_) => TransactionForm(type: type),
    );

    if (result == null) return;

    setState(() {
      widget.financeService.transactionService.addTransaction(result);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MonthCard(
              curMonth: curMonth,
              monthChanged: (month) {
                setState(() => curMonth = month);
              },
            ),
            SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TotalAmountCard(
                    type: CardType.income,
                    amount: totalIncome,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: TotalAmountCard(
                    type: CardType.expense,
                    amount: totalExpense,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            if (currentBudget == null)
              SizedBox(
                width: double.infinity,
                height: 54,
                child: OutlinedButton(
                  onPressed: setBudget,
                  style: OutlinedButton.styleFrom(
                    backgroundColor: AppColors.surface,
                    foregroundColor: AppColors.textPrimary,
                    side: BorderSide(color: AppColors.border),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Set Monthly Budget',
                    style: TextStyle(fontSize: AppTexts.body),
                  ),
                ),
              )
            else
              BudgetCard(
                remaining: widget.financeService.getBudgetRemaining(
                  year: curMonth.year,
                  month: curMonth.month,
                ),
                totalBudgeted: currentBudget!.limitAmount,
                onEdit: setBudget,
                onDelete: () => deleteBudget(currentBudget!.id),
              ),
            SizedBox(height: 26),
            Text(
              'Today expenses',
              style: TextStyle(
                fontSize: AppTexts.normal,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 12),
            Expanded(
              child: todayExpenses.isEmpty
                  ? Center(
                      child: Text(
                        'No expenses today',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: AppTexts.body,
                        ),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.only(bottom: 16),
                      children: [
                        for (final expense in todayExpenses) ...[
                          TransactionCard(transaction: expense),
                          SizedBox(height: 15),
                        ],
                      ],
                    ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAddTransaction,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.surface,
        child: Text('+', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
