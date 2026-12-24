import 'package:flutter/material.dart';

enum Month {
  jan('January'),
  feb('February'),
  mar('March'),
  apr('April'),
  may('May'),
  jun('June'),
  jul('July'),
  aug('August'),
  sep('September'),
  oct('October'),
  nov('November'),
  dec('December');

  const Month(this.label);

  final String label;
}

class MonthCard extends StatelessWidget {
  const MonthCard({
    super.key,
    required this.curMonth,
    required this.monthChanged,
  });

  final DateTime curMonth;
  final ValueChanged<DateTime> monthChanged;

  String get curMonthYear =>
      '${Month.values[curMonth.month - 1].label} ${curMonth.year}';

  void previousMonth() {
    monthChanged(DateTime(curMonth.year, curMonth.month - 1));
  }

  void nextMonth() {
    monthChanged(DateTime(curMonth.year, curMonth.month + 1));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.black),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: previousMonth,
            icon: const Icon(
              Icons.chevron_left_rounded,
              color: Colors.grey,
              size: 24,
            ),
          ),
          Expanded(
            child: Text(
              curMonthYear,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black, fontSize: 15),
            ),
          ),
          IconButton(
            onPressed: nextMonth,
            icon: const Icon(
              Icons.chevron_right_rounded,
              color: Colors.grey,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }
}
