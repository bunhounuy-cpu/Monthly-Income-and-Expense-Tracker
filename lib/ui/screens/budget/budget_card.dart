import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';

class BudgetCard extends StatelessWidget {
  const BudgetCard({
    super.key,
    required this.remaining,
    required this.totalBudgeted,
    required this.onEdit,
    required this.onDelete,
  });

  final double remaining;
  final double totalBudgeted;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  // title + amount
  Widget amountCard(String title, double amount) {
    return Expanded(
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(color: AppColors.surface, fontSize: AppTexts.small),
          ),
          SizedBox(height: 8),
          Text(
            '$amount \$',
            style: TextStyle(
              color: AppColors.surface,
              fontSize: AppTexts.normal,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Drop down menu (...) for delete and edit
  Widget dropDownMenu() {
    return PopupMenuButton(
      icon: Icon(Icons.more_horiz, color: AppColors.surface),
      onSelected: (value) {
        if (value == 'edit') {
          onEdit();
        } else if (value == 'delete') {
          onDelete();
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'edit',
          child: Row(
            children: [
              Icon(Icons.edit, size: 18, color: AppColors.textPrimary),
              SizedBox(width: 10),
              Text('Edit', style: TextStyle(color: AppColors.textPrimary)),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete, size: 18, color: AppColors.expense),
              SizedBox(width: 10),
              Text('Delete', style: TextStyle(color: AppColors.expense)),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.primary,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(alignment: Alignment.centerRight, child: dropDownMenu()),
          Padding(
            padding: EdgeInsets.only(left: 16, right: 16, bottom: 25),
            child: Row(
              children: [
                amountCard('Remaining Budget', remaining),
                Container(width: 1, height: 45, color: AppColors.border),
                amountCard('Total Budgeted', totalBudgeted),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
