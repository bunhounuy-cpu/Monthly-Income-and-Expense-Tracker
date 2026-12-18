import 'package:uuid/uuid.dart';

const _uuid = Uuid();

abstract class Transaction {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String? note;

  Transaction({
    String? id,
    required this.title,
    required this.amount,
    required this.date,
    this.note,
  }) : id = id ?? _uuid.v4();
}
