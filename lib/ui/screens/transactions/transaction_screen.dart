import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/model/expense.dart';
import 'package:monthly_income_and_expense_tracker/model/income.dart';
import 'package:monthly_income_and_expense_tracker/model/transaction.dart';
import 'package:monthly_income_and_expense_tracker/service/finance_service.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/transactions/form/transaction_form.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/transactions/button/add_transaction_button.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';
import 'package:monthly_income_and_expense_tracker/ui/widgets/month_card.dart';
import 'package:monthly_income_and_expense_tracker/ui/widgets/transaction_tile.dart';

enum TransactionFilter {
  allTransaction('All Transaction'),
  income('Income'),
  expense('Expense');

  const TransactionFilter(this.label);

  final String label;
}

class TransactionScreen extends StatefulWidget {
  const TransactionScreen({super.key, required this.financeService});

  final FinanceService financeService;

  @override
  State<TransactionScreen> createState() => _TransactionScreenState();
}

class _TransactionScreenState extends State<TransactionScreen> {
  DateTime curMonth = DateTime(DateTime.now().year, DateTime.now().month);
  TransactionFilter filter = TransactionFilter.allTransaction;

  List<Transaction> get allTransactions => widget.financeService
      .getMonthlyTransactions(year: curMonth.year, month: curMonth.month);

  List<Expense> get allExpenses => widget.financeService.getMonthlyExpenses(
    year: curMonth.year,
    month: curMonth.month,
  );

  List<Income> get allIncomes => widget.financeService.getMonthlyIncomes(
    year: curMonth.year,
    month: curMonth.month,
  );

  List<Transaction> get content {
    final List<Transaction> result = switch (filter) {
      TransactionFilter.allTransaction => allTransactions,
      TransactionFilter.income => allIncomes,
      TransactionFilter.expense => allExpenses,
    };

    return result.reversed.toList();
  }

  void onCreateTransaction(TransactionType type) async {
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
          SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: AddTransactionButton(
                  type: TransactionType.income,
                  onPressed: () => onCreateTransaction(TransactionType.income),
                ),
              ),
              SizedBox(width: 14),
              Expanded(
                child: AddTransactionButton(
                  type: TransactionType.expense,
                  onPressed: () => onCreateTransaction(TransactionType.expense),
                ),
              ),
            ],
          ),
          SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                filter.label,
                style: TextStyle(
                  fontSize: AppTexts.normal,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              PopupMenuButton<TransactionFilter>(
                icon: Icon(Icons.filter_list, color: AppColors.textPrimary),
                onSelected: (selected) {
                  setState(() => filter = selected);
                },
                itemBuilder: (context) => [
                  for (final item in TransactionFilter.values)
                    PopupMenuItem(value: item, child: Text(item.label)),
                ],
              ),
            ],
          ),
          SizedBox(height: 12),
          Expanded(
            child: content.isEmpty
                ? Center(
                    child: Text(
                      'No transactions',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: AppTexts.body,
                      ),
                    ),
                  )
                : ListView(
                    padding: EdgeInsets.only(bottom: 16),
                    children: [
                      for (final transaction in content) ...[
                        TransactionCard(transaction: transaction),
                        SizedBox(height: 15),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
