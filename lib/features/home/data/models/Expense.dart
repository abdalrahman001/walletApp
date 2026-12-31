import 'package:cloud_firestore/cloud_firestore.dart';

import 'ExpenseCategory.dart';

class Expense {

  static const String tableName = 'expenses';

  final String? id;
  final String title;
  final String description;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;


  const Expense({
    this.id,
    required this.title,
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });


  Expense copyWith({
    String? id,
    String? title,
    String? description,
    double? amount,
    ExpenseCategory? category,
    DateTime? date,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'amount': amount,
      'category': category.toMap(),
      'date': Timestamp.fromDate(date),
    };
  }

  factory Expense.fromMap(Map<String, dynamic> map) {
    final rawDate = map['date'];
    final date = rawDate is Timestamp
        ? rawDate.toDate()
        : rawDate is DateTime
            ? rawDate
            : DateTime.now();

    return Expense(
      id: map['id'] as String?,
      title: map['title'] as String? ?? '',
      description: map['description'] as String? ?? '',
      amount: (map['amount'] as num).toDouble(),
      category: ExpenseCategory.fromMap(
        Map<String, dynamic>.from(map['category'] as Map),
      ),
      date: date,
    );
  }
}
