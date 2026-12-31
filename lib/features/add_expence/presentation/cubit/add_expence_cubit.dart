import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:walletapp/features/home/data/models/ExpenseCategory.dart';

import 'add_expence_state.dart';


class AddExpenseCubit extends Cubit<AddExpenseState> {

  AddExpenseCubit() : super(AddExpenseState());


  void selectCategory(ExpenseCategory category) {
    emit(state.copyWith(category:category));
  }

}