import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/add_expence/domain/use_cases/add_expense_use_case.dart';
import 'package:walletapp/features/home/data/models/Expense.dart';
import 'package:walletapp/features/home/data/models/ExpenseCategory.dart';

import 'add_expence_state.dart';


class AddExpenseCubit extends Cubit<AddExpenseState> {

  static const int _maxLength = 9;
  static const int _maxDecimals = 2;

  final AddExpenseUseCase addExpenseUseCase;

  AddExpenseCubit({required this.addExpenseUseCase}) : super(AddExpenseState());


  void selectCategory(ExpenseCategory category) {
    emit(state.copyWith(category:category));
  }

  void selectDate(DateTime date) {
    emit(state.copyWith(date: date));
  }

  void updateNote(String note) {
    emit(state.copyWith(note: note));
  }

  void onKeyTap(String key) {
    if (key == 'backspace') {
      deleteLast();
    } else {
      addDigit(key);
    }
  }

  Future<void> addExpense() async {
    final amount = double.tryParse(state.amount);

    if (amount == null || amount <= 0) {
      emit(state.copyWith(
        error: const AppException('ادخل مبلغ صحيح'),
        clearSuccess: true,
      ));
      return;
    }

    emit(state.copyWith(
      loading: true,
      clearError: true,
      clearSuccess: true,
    ));

    final res = await addExpenseUseCase(
      expense: Expense(
        title: state.selectedCategory.name,
        description: state.note,
        amount: amount,
        category: state.selectedCategory,
        date: state.date,
      ),
    );


    res.fold(
      (l) => emit(state.copyWith(error: l, loading: false)),
      (r) => emit(state.copyWith(success: r, loading: false)),
    );
  }

  void addDigit(String digit) {
    final amount = state.amount;

    if (amount.length >= _maxLength) return;

    if (amount == '0') {
      if (digit == '0') return;
      emit(state.copyWith(amount: digit));
      return;
    }

    final parts = amount.split('.');
    if (parts.length == 2 && parts[1].length >= _maxDecimals) return;

    emit(state.copyWith(amount: '$amount$digit'));
  }


  void deleteLast() {
    final amount = state.amount;

    if (amount.length <= 1) {
      emit(state.copyWith(amount: '0'));
      return;
    }

    emit(state.copyWith(amount: amount.substring(0, amount.length - 1)));
  }

}
