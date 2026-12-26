import 'package:flutter/material.dart';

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
              style: TextStyle(fontSize: 15),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 26,
              decoration: BoxDecoration(
                color: Color(0xFFEAECEF),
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
                          color: Color(0xFF6C4CE6),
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
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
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
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
