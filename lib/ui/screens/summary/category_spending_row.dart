import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';

class CategorySpendingRow extends StatelessWidget {
  const CategorySpendingRow({
    super.key,
    required this.category,
    required this.amount,
    required this.percentage,
  });

  final String category;
  final double amount;
  final double percentage;

  int get percentRounded => (percentage * 100).round();

  double get clampedPercentage => percentage.clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              category,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: AppTexts.body,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 26,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Stack(
                alignment: Alignment.centerRight,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: FractionallySizedBox(
                      widthFactor: clampedPercentage,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(13),
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Text(
                      '$percentRounded%',
                      style: TextStyle(
                        fontSize: AppTexts.small,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(width: 10),
          SizedBox(
            width: 82,
            child: Text(
              '\$${amount.toStringAsFixed(2)}',
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: AppTexts.body,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
