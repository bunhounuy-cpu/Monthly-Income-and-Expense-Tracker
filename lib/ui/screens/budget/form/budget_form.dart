import 'package:flutter/material.dart';

class BudgetForm extends StatefulWidget {
  const BudgetForm({super.key, this.initialAmount});

  final double? initialAmount;

  @override
  State<BudgetForm> createState() => _BudgetFormState();
}

class _BudgetFormState extends State<BudgetForm> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountController;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(
      text: widget.initialAmount?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  String? validateAmount(String? value) {
    if (value == null || value.isEmpty) {
      return 'Amount must not be empty';
    }
    final double? amount = double.tryParse(value);
    if (amount == null) {
      return 'Enter a valid number';
    }
    if (amount <= 0) {
      return 'Amount must be greater than 0';
    }
    return null;
  }

  double? get amount => double.tryParse(_amountController.text);
  void onSavePressed() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.pop<double>(context, amount!);
  }

  void onCancelPressed() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Set Monthly Budget'),
      content: Form(
        key: _formKey,
        child: TextFormField(
          controller: _amountController,
          decoration: InputDecoration(
            label: Text('Budget Amount'),
            hintText: 'Enter budget amount',
          ),
          validator: validateAmount,
        ),
      ),
      actions: [
        TextButton(onPressed: onCancelPressed, child: Text('Cancel')),
        TextButton(
          onPressed: onSavePressed,
          child: widget.initialAmount == null ? Text('Save') : Text('Update'),
        ),
      ],
    );
  }
}
