import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/mock_data/mock_data.dart';
import 'package:monthly_income_and_expense_tracker/service/finance_service.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/app.dart';

void main() {
  final financeService = FinanceService();
  loadMockData(financeService);
  runApp(App(financeService: financeService));
}
