import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.surface,
      centerTitle: true,
      shape: Border(bottom: BorderSide(color: AppColors.border)),
      title: Text(
        title,
        style: TextStyle(
          color: AppColors.textPrimary,
          fontSize: AppTexts.normal,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
