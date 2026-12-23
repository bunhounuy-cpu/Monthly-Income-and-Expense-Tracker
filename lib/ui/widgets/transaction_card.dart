import 'package:flutter/material.dart';

enum TransactionType { income, expense }

class TransactionCard extends StatelessWidget {
  const TransactionCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.amount,
    required this.type,
  });

  final String title;
  final String? subtitle;
  final double amount;
  final TransactionType type;

  Color get color => type == TransactionType.income ? Colors.green : Colors.red;

  String get formattedAmount => type == TransactionType.income
      ? '+${amount.toString()} \$'
      : '-${amount.toString()} \$';

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.white,
      leading: Container(
        width: 4,
        height: 40,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(2),
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      subtitle: subtitle != null
          ? Text(subtitle!, style: const TextStyle(color: Colors.grey))
          : null,
      trailing: Text(
        formattedAmount,
        style: TextStyle(
          color: color,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
