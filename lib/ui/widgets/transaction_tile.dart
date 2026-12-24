import 'package:flutter/material.dart';

enum TransactionType { income, expense }

class TransactionCard extends StatelessWidget {
  const TransactionCard({
    super.key,
    required this.title,
    required this.amount,
    required this.type,
  });

  final String title;
  final double amount;
  final TransactionType type;

  Color get color => type == TransactionType.income ? Colors.green : Colors.red;

  String get _amount => type == TransactionType.income
      ? '+${amount.toString()} \$'
      : '-${amount.toString()} \$';

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.white,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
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
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      trailing: Text(_amount, style: TextStyle(color: color)),
    );
  }
}
