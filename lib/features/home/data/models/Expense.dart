
import 'ExpenseCategory.dart';

class Expense {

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
    String? title,
    String? description,
    double? amount,
    ExpenseCategory? category,
    DateTime? date,
  }) {
    return Expense(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
    );
  }
}