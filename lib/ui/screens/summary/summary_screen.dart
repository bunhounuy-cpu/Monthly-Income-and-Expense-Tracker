import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/model/budget.dart';
import 'package:monthly_income_and_expense_tracker/model/expense.dart';
import 'package:monthly_income_and_expense_tracker/service/finance_service.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/summary/category_spending_row.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';
import 'package:monthly_income_and_expense_tracker/ui/widgets/month_card.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key, required this.financeService});

  final FinanceService financeService;

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  DateTime curMonth = DateTime(DateTime.now().year, DateTime.now().month);

  double get totalIncome => widget.financeService.totalIncome(
    year: curMonth.year,
    month: curMonth.month,
  );

  double get totalExpense => widget.financeService.totalExpense(
    year: curMonth.year,
    month: curMonth.month,
  );

  double get balance => widget.financeService.getMonthlyBalance(
    year: curMonth.year,
    month: curMonth.month,
  );

  Budget? get budget => widget.financeService.getMonthlyBudget(
    year: curMonth.year,
    month: curMonth.month,
  );

  double get remainingBudget => widget.financeService.getBudgetRemaining(
    year: curMonth.year,
    month: curMonth.month,
  );

  Map<ExpenseCategory, double> get spendingByCategory => widget.financeService
      .expensesByCategory(year: curMonth.year, month: curMonth.month);

  String formatCategory(ExpenseCategory category) {
    final name = category.name.toLowerCase();
    return name[0].toUpperCase() + name.substring(1);
  }

  Widget summaryRow(String label, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: AppTexts.body,
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: AppTexts.body,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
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
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              children: [
                Text(
                  'Monthly Summary',
                  style: TextStyle(
                    fontSize: AppTexts.normal,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 8),
                Divider(color: AppColors.border),
                summaryRow('Total Income', '$totalIncome \$'),
                summaryRow('Total Expense', '$totalExpense \$'),
                summaryRow('Balance', '$balance \$'),
                if (budget != null) ...[
                  summaryRow('Monthly Budget', '${budget!.limitAmount} \$'),
                  summaryRow('Remaining Budget', '$remainingBudget \$'),
                ],
              ],
            ),
          ),
          SizedBox(height: 24),
          Text(
            'Spending by Category',
            style: TextStyle(
              fontSize: AppTexts.normal,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 12),
          Expanded(
            child: ListView(
              padding: EdgeInsets.only(bottom: 16),
              children: [
                for (final category in ExpenseCategory.values)
                  CategorySpendingRow(
                    category: formatCategory(category),
                    amount: spendingByCategory[category] ?? 0,
                    percentage: totalExpense == 0
                        ? 0
                        : (spendingByCategory[category] ?? 0) / totalExpense,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
