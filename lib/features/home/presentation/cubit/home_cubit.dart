import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:walletapp/features/home/data/models/Expense.dart';
import 'package:walletapp/features/home/data/models/ExpenseCategory.dart';
import 'package:walletapp/features/home/data/models/category_summery.dart';
import 'package:walletapp/features/home/domain/use_cases/get_user_expenses_use_case.dart';

import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetUserExpensesUseCase getUserExpensesUseCase;

  HomeCubit({required this.getUserExpensesUseCase}) : super(const HomeState()){
    getExpenses();
  }

  Future<void> getExpenses() async {
    emit(state.copyWith(loading: true, clearError: true));

    final res = await getUserExpensesUseCase();


    res.fold(
      (l) => emit(state.copyWith(error: l, loading: false)),
      (r) => emit(
        state.copyWith(
          loading: false,
          recentExpenses: r.take(5).toList(),
          categorySummaries: buildCategorySummaries(r),
          totalAmount: r.fold<double>(0, (sum, expense) => sum + expense.amount),
        ),
      ),
    );
  }

  List<CategorySummery> buildCategorySummaries(List<Expense> expenses) {
    final Map<String, ExpenseCategory> categories = {};
    final Map<String, double> totals = {};

    for (final expense in expenses) {
      final id = expense.category.id;
      categories[id] = expense.category;
      totals[id] = (totals[id] ?? 0) + expense.amount;
    }

    final total = expenses.fold<double>(
      0,
      (sum, expense) => sum + expense.amount,
    );

    final summaries = totals.entries.map((entry) {
      return CategorySummery(
        category: categories[entry.key]!,
        amount: entry.value,
        percentage: total == 0 ? 0 : (entry.value / total) * 100,
      );
    }).toList();

    summaries.sort((a, b) => b.amount.compareTo(a.amount));

    return summaries;
  }
}
