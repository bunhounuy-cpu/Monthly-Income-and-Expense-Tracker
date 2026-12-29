import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/model/expense.dart';
import 'package:monthly_income_and_expense_tracker/model/income.dart';
import 'package:monthly_income_and_expense_tracker/model/transaction.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';
import 'package:monthly_income_and_expense_tracker/ui/widgets/transaction_tile.dart';

class TransactionForm extends StatefulWidget {
  const TransactionForm({super.key, required this.type});

  final TransactionType type;

  @override
  State<TransactionForm> createState() => _TransactionFormState();
}

class _TransactionFormState extends State<TransactionForm> {
  final formKey = GlobalKey<FormState>();
  final titleController = TextEditingController();
  final amountController = TextEditingController();
  final noteController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  IncomeCategory selectedIncomeCategory = IncomeCategory.ALLOWANCE;
  ExpenseCategory selectedExpenseCategory = ExpenseCategory.FOOD;

  bool get isIncome => widget.type == TransactionType.income;

  String get formTitle => isIncome ? 'Income' : 'Expense';

  String get date =>
      '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}';

  @override
  void dispose() {
    titleController.dispose();
    amountController.dispose();
    noteController.dispose();
    super.dispose();
  }

  String? validateTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Title must not be empty';
    }
    return null;
  }

  String? validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Amount must not be empty';
    }
    final amount = double.tryParse(value);
    if (amount == null) {
      return 'Enter a valid number';
    }
    if (amount <= 0) {
      return 'Amount must be greater than 0';
    }
    return null;
  }

  void pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() => selectedDate = picked);
    }
  }

  void onCreatePressed() {
    if (!formKey.currentState!.validate()) return;

    final title = titleController.text;
    final amount = double.parse(amountController.text);
    final noteText = noteController.text;
    final note = noteText.isEmpty ? null : noteText;

    final Transaction transaction = isIncome
        ? Income(
            title: title,
            amount: amount,
            date: selectedDate,
            note: note,
            category: selectedIncomeCategory,
          )
        : Expense(
            title: title,
            amount: amount,
            date: selectedDate,
            note: note,
            category: selectedExpenseCategory,
          );

    Navigator.pop<Transaction>(context, transaction);
  }

  void onCancelPressed() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Text(
                formTitle,
                style: TextStyle(
                  fontSize: AppTexts.normal,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            SizedBox(height: 10),
            Divider(color: AppColors.border),
            SizedBox(height: 12),
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'Title'),
              validator: validateTitle,
            ),
            SizedBox(height: 12),
            TextFormField(
              controller: amountController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(labelText: 'Amount'),
              validator: validateAmount,
            ),
            SizedBox(height: 16),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Date: $date',
                    style: TextStyle(
                      fontSize: AppTexts.body,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  TextButton(onPressed: pickDate, child: Text('Pick Date')),
                ],
              ),
            ),
            Divider(height: 1, color: AppColors.border),
            SizedBox(height: 14),
            isIncome
                ? DropdownButton<IncomeCategory>(
                    value: selectedIncomeCategory,
                    isExpanded: true,
                    items: [
                      for (final category in IncomeCategory.values)
                        DropdownMenuItem(
                          value: category,
                          child: Text(category.name),
                        ),
                    ],
                    onChanged: (newCategory) {
                      if (newCategory == null) return;
                      setState(() => selectedIncomeCategory = newCategory);
                    },
                  )
                : DropdownButton<ExpenseCategory>(
                    value: selectedExpenseCategory,
                    isExpanded: true,
                    items: [
                      for (final category in ExpenseCategory.values)
                        DropdownMenuItem(
                          value: category,
                          child: Text(category.name),
                        ),
                    ],
                    onChanged: (newCategory) {
                      if (newCategory == null) return;
                      setState(() => selectedExpenseCategory = newCategory);
                    },
                  ),
            SizedBox(height: 10),
            TextFormField(
              controller: noteController,
              decoration: InputDecoration(labelText: 'Note (optional)'),
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.only(top: 16, bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(onPressed: onCancelPressed, child: Text('Cancel')),
                  SizedBox(width: 12),
                  TextButton(onPressed: onCreatePressed, child: Text('Create')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
