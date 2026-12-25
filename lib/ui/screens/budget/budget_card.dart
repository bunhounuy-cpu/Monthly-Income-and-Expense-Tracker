import 'package:flutter/material.dart';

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
          Text(title, style: TextStyle(color: Colors.white)),
          const SizedBox(height: 8),
          Text('$amount', style: TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  // Drop down menu (...) for delete and edit
  Widget dropDownMenu() {
    return PopupMenuButton(
      icon: const Icon(Icons.more_horiz, color: Colors.white),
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
              Icon(Icons.edit, size: 18, color: Colors.black87),
              SizedBox(width: 10),
              Text('Edit', style: TextStyle(color: Colors.black87)),
            ],
          ),
        ),

        PopupMenuItem(
          value: 'delete',
          child: Row(
            children: [
              Icon(Icons.delete, size: 18, color: Colors.red),
              SizedBox(width: 10),
              Text('Delete', style: TextStyle(color: Colors.red)),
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
        color: Colors.blue,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(alignment: Alignment.centerRight, child: dropDownMenu()),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 25),
            child: Row(
              children: [
                amountCard('Remaining Budget', remaining),
                Container(width: 1, height: 45, color: Colors.grey),
                amountCard('Total Budgeted', totalBudgeted),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
