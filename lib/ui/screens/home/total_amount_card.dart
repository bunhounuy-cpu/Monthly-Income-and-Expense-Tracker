import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';

enum CardType { income, expense }

class TotalAmountCard extends StatelessWidget {
  const TotalAmountCard({super.key, required this.type, required this.amount});

  final CardType type;
  final double amount;

  String get title =>
      type == CardType.income ? 'Total Income' : 'Total Expense';

  String get _amount => amount.toString();

  Color get color =>
      type == CardType.income ? AppColors.income : AppColors.expense;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: color,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              color: AppColors.surface,
              fontSize: AppTexts.body,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 12),
          Text(
            '$_amount \$',
            style: TextStyle(
              color: AppColors.surface,
              fontSize: AppTexts.large,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
