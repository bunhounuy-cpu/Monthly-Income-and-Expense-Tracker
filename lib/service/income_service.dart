import 'package:Monthly_Income_and_Expense_Tracker/model/income.dart';

class IncomeService {
  final List<Income> _incomes = [];

  List<Income> get incomes => List.unmodifiable(_incomes);

  void addIncome({
    required String title,
    required double amount,
    required DateTime date,
    String? note,
    required IncomeCategory incomeType,
  }) {
    if (title.trim().isEmpty) throw Exception('title must not be empty.');
    if (amount <= 0) throw Exception('Amount must be bigger than 0');

    _incomes.add(
      Income(
        title: title,
        amount: amount,
        date: date,
        note: note,
        category: incomeType,
      ),
    );
  }

  void deleteIncome({required String id}) {
    final income = _findIncomeOrNull(id);
    if (income == null) {
      throw StateError('Income with id "$id" was not found.');
    }

    _incomes.remove(income);
  }

  Income? getIncomeById(String id) => _findIncomeOrNull(id);

  Income? _findIncomeOrNull(String id) {
    for (final income in _incomes) {
      if (income.id == id) {
        return income;
      }
    }
    return null;
  }
}
