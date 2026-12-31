
import 'package:equatable/equatable.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/home/data/models/ExpenseCategory.dart';
import 'package:walletapp/features/home/presentation/views/home_view.dart';

class AddExpenseState extends Equatable{
  final ExpenseCategory selectedCategory;
  final bool? success;
  final AppException? error;
  final String amount;
  final DateTime date;
  final String note;
  final bool loading;

  AddExpenseState({
    ExpenseCategory? category,
    this.success,
    this.error,
    this.amount = '0',
    DateTime? date,
    this.note = '',
    this.loading = false,
  }) : selectedCategory = category??categories.first,
       date = date ?? DateTime.now();

  AddExpenseState copyWith({
    ExpenseCategory? category,
    bool? success,
    AppException? error,
    bool clearError = false,
    bool clearSuccess = false,
    String? amount,
    DateTime? date,
    String? note,
    bool? loading,
  })=>AddExpenseState(
    category: category??this.selectedCategory,
    success: clearSuccess ? null : success??this.success,
    error: clearError ? null : error??this.error,
    amount: amount??this.amount,
    date: date??this.date,
    note: note??this.note,
    loading: loading??this.loading,
  );
  @override
  // TODO: implement props
  List<Object?> get props => [
    selectedCategory,
    success,
    error,
    amount,
    date,
    note,
    loading,
  ];
}
