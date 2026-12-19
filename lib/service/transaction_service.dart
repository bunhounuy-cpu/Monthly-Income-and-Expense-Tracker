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
    _validateTransaction(transaction);

    if (_findTransactionOrNull(transaction.id) != null) {
      throw Exception(
        'Transaction with id "${transaction.id}" already exists.',
      );
    }

    _transactions.add(transaction);
  }

  void updateTransaction(Transaction updatedTransaction) {
    _validateTransaction(updatedTransaction);

    final index = _transactions.indexWhere(
      (transaction) => transaction.id == updatedTransaction.id,
    );
    if (index == -1) {
      throw Exception(
        'Transaction with id "${updatedTransaction.id}" was not found.',
      );
    }

    final existing = _transactions[index];
    if (existing.runtimeType != updatedTransaction.runtimeType) {
      throw Exception(
        'Cannot change transaction type from ${existing.runtimeType} to ${updatedTransaction.runtimeType}.',
      );
    }

    _transactions[index] = updatedTransaction;
  }

  void deleteTransaction({required String id}) {
    final transaction = _findTransactionOrNull(id);
    if (transaction == null) {
      throw Exception('Transaction with id "$id" was not found.');
    }

    _transactions.remove(transaction);
  }

  void _validateTransaction(Transaction transaction) {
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
