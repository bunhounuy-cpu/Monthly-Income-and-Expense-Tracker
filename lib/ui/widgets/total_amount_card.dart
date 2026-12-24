import 'package:flutter/material.dart';

enum CardType { income, expense }

class TotalAmountCard extends StatelessWidget {
  const TotalAmountCard({super.key, required this.type, required this.amount});

  final CardType type;
  final double amount;

  String get title =>
      type == CardType.income ? 'Total Income' : 'Total Expense';

  String get _amount => amount.toString();

  Color get color => type == CardType.income ? Colors.green : Colors.red;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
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
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$_amount \$',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
