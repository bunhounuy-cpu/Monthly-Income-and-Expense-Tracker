import 'package:monthly_income_and_expense_tracker/model/expense.dart';
import 'package:monthly_income_and_expense_tracker/model/income.dart';
import 'package:monthly_income_and_expense_tracker/model/transaction.dart';

class TransactionService {
  final List<Transaction> _transactions = [];

  List<Transaction> get transactions => List.unmodifiable(_transactions);

  List<Income> get incomes =>
      List.unmodifiable(_transactions.whereType<Income>());

  List<Expense> get expenses =>
      List.unmodifiable(_transactions.whereType<Expense>());

  void addTransaction(Transaction transaction) {
    _validateTitleAndAmount(transaction);

    if (_findTransactionOrNull(transaction.id) != null) {
      throw Exception(
        'Transaction with id "${transaction.id}" already exists.',
      );
    }

    _transactions.add(transaction);
  }

  void deleteTransaction({required String id}) {
    final transaction = _findTransactionOrNull(id);
    if (transaction == null) {
      throw Exception('Transaction with id "$id" was not found.');
    }

    _transactions.remove(transaction);
  }

  void _validateTitleAndAmount(Transaction transaction) {
    if (transaction.title.trim().isEmpty) {
      throw Exception('title must not be empty.');
    }
    if (transaction.amount <= 0) {
      throw Exception('Amount must be bigger than 0');
    }
  }

  Transaction? _findTransactionOrNull(String id) {
    for (final transaction in _transactions) {
      if (transaction.id == id) {
        return transaction;
      }
    }
    return null;
  }
}
