import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';
import 'package:monthly_income_and_expense_tracker/ui/widgets/transaction_tile.dart';

class AddTransactionButton extends StatelessWidget {
  const AddTransactionButton({
    super.key,
    required this.type,
    required this.onPressed,
  });

  final TransactionType type;
  final VoidCallback onPressed;

  String get label => type == TransactionType.income ? 'Income' : 'Expense';

  Color get color =>
      type == TransactionType.income ? AppColors.income : AppColors.expense;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 60,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(Icons.add, size: 20),
        label: Text(label, style: TextStyle(fontSize: AppTexts.body)),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: AppColors.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}
