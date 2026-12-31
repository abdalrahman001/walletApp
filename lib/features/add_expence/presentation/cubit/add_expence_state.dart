
import 'package:equatable/equatable.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/home/data/models/ExpenseCategory.dart';
import 'package:walletapp/features/home/presentation/views/home_view.dart';

class AddExpenseState extends Equatable{
  final ExpenseCategory selectedCategory;
  final bool? success;
  final AppException? error;

  AddExpenseState({ExpenseCategory? category, this.success, this.error})
  : selectedCategory = category??categories.first;

  AddExpenseState copyWith({
    ExpenseCategory? category,
    bool? success,
    AppException? error,
  })=>AddExpenseState(
    category: category??this.selectedCategory,
    success: success??this.success,
    error: error??this.error,
  );
  @override
  // TODO: implement props
  List<Object?> get props => [
    selectedCategory,
    success,
    error,
  ];
}

