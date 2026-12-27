import 'package:flutter/material.dart';
import 'package:monthly_income_and_expense_tracker/service/finance_service.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/compare/compare_screen.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/home/home_screen.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/summary/summary_screen.dart';
import 'package:monthly_income_and_expense_tracker/ui/screens/transactions/transaction_screen.dart';
import 'package:monthly_income_and_expense_tracker/ui/theme/theme.dart';
import 'package:monthly_income_and_expense_tracker/ui/widgets/app_bottom_navigation.dart';
import 'package:monthly_income_and_expense_tracker/ui/widgets/top_bar.dart';

class App extends StatefulWidget {
  const App({super.key, required this.financeService});

  final FinanceService financeService;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  int currentIndex = 0;

  final List<String> titles = ['Home', 'Transactions', 'Summary', 'Compare'];

  List<Widget> get screens => [
    HomeScreen(financeService: widget.financeService),
    TransactionScreen(financeService: widget.financeService),
    SummaryScreen(financeService: widget.financeService),
    CompareScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Monthly Income & Expense Tracker',
      theme: AppTheme.lightTheme,
      home: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(kToolbarHeight),
          child: TopBar(title: titles[currentIndex]),
        ),
        body: screens[currentIndex],
        bottomNavigationBar: AppBottomNavigation(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() => currentIndex = index);
          },
        ),
      ),
    );
  }
}
