import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/model/income.dart';
import 'package:monthly_income_and_expense_tracker/model/transaction.dart';

enum TransactionType { income, expense }

class TransactionCard extends StatelessWidget {
  const TransactionCard({super.key, required this.transaction});

  final Transaction transaction;

  bool get isIncome => transaction is Income;

  Color get color => isIncome ? Colors.green : Colors.red;

  String get amount =>
      isIncome ? '+${transaction.amount} \$' : '-${transaction.amount} \$';

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Container(width: 4, decoration: BoxDecoration(color: color)),
        title: Text(transaction.title, style: TextStyle(fontSize: 16)),
        subtitle: Text(
          '${transaction.date.day}/${transaction.date.month}/${transaction.date.year}',
          style: TextStyle(fontSize: 12),
        ),
        trailing: Text(amount, style: TextStyle(color: color)),
      ),
    );
  }
}
