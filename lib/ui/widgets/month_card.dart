import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';

enum Month {
  jan('January'),
  feb('February'),
  mar('March'),
  apr('April'),
  may('May'),
  jun('June'),
  jul('July'),
  aug('August'),
  sep('September'),
  oct('October'),
  nov('November'),
  dec('December');

  const Month(this.label);

  final String label;
}

class MonthCard extends StatelessWidget {
  const MonthCard({
    super.key,
    required this.curMonth,
    required this.monthChanged,
  });

  final DateTime curMonth;
  final ValueChanged<DateTime> monthChanged;

  String get curMonthYear =>
      '${Month.values[curMonth.month - 1].label} ${curMonth.year}';

  void previousMonth() {
    monthChanged(DateTime(curMonth.year, curMonth.month - 1));
  }

  void nextMonth() {
    monthChanged(DateTime(curMonth.year, curMonth.month + 1));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: previousMonth,
            icon: Icon(
              Icons.chevron_left_rounded,
              color: AppColors.textSecondary,
              size: 24,
            ),
          ),
          Expanded(
            child: Text(
              curMonthYear,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: AppTexts.body,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            onPressed: nextMonth,
            icon: Icon(
              Icons.chevron_right_rounded,
              color: AppColors.textSecondary,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
