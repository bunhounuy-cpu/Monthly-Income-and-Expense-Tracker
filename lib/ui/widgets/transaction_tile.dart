import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/model/income.dart';
import 'package:monthly_income_and_expense_tracker/model/transaction.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';

enum TransactionType { income, expense }

class TransactionCard extends StatelessWidget {
  const TransactionCard({super.key, required this.transaction});

  final Transaction transaction;

  bool get isIncome => transaction is Income;

  Color get color => isIncome ? AppColors.income : AppColors.expense;

  String get amount =>
      isIncome ? '+${transaction.amount} \$' : '-${transaction.amount} \$';

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(width: 4, decoration: BoxDecoration(color: color)),
        title: Text(
          transaction.title,
          style: TextStyle(
            fontSize: AppTexts.body,
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          '${transaction.date.day}/${transaction.date.month}/${transaction.date.year}',
          style: TextStyle(
            fontSize: AppTexts.small,
            color: AppColors.textSecondary,
          ),
        ),
        trailing: Text(
          amount,
          style: TextStyle(
            color: color,
            fontSize: AppTexts.body,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
