import 'ExpenseCategory.dart';

class CategorySummery {
  final ExpenseCategory category;
  final double amount;
  final double percentage;

  const CategorySummery({
    required this.category,
    required this.amount,
    required this.percentage,
  });

  CategorySummery copyWith({
    ExpenseCategory? category,
    double? amount,
    double? percentage,
  }) {
    return CategorySummery(
      category: category ?? this.category,
      amount: amount ?? this.amount,
      percentage: percentage ?? this.percentage,
    );
  }
}