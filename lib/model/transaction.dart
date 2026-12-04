import 'package:uuid/uuid.dart';

var uuid = Uuid();

abstract class Transaction {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String? note;

  Transaction({
    required this.title,
    required this.amount,
    required this.date,
    this.note,
  }): id = uuid.v4();
}
