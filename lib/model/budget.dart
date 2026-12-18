import 'package:uuid/uuid.dart';

const _uuid = Uuid();

class Budget {
  final String id;
  final int year;
  final int month;
  double _limitAmount;

  Budget({required this.year, required this.month, required this._limitAmount})
    : id = _uuid.v4();

  double get limitAmount => _limitAmount;

  set limitAmount(double newLimitAmount) {
    if (newLimitAmount <= 0) throw Exception('Amount must be bigger than 0');
    _limitAmount = newLimitAmount;
  }
}
