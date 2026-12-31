import 'package:equatable/equatable.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/home/data/models/Expense.dart';
import 'package:walletapp/features/home/data/models/category_summery.dart';

class HomeState extends Equatable {
  final bool loading;
  final AppException? error;
  final List<CategorySummery> categorySummaries;
  final List<Expense> recentExpenses;
  final double totalAmount;

  const HomeState({
    this.loading = false,
    this.error,
    this.categorySummaries = const [],
    this.recentExpenses = const [],
    this.totalAmount = 0,
  });

  HomeState copyWith({
    bool? loading,
    AppException? error,
    bool clearError = false,
    List<CategorySummery>? categorySummaries,
    List<Expense>? recentExpenses,
    double? totalAmount,
  }) {
    return HomeState(
      loading: loading ?? this.loading,
      error: clearError ? null : error ?? this.error,
      categorySummaries: categorySummaries ?? this.categorySummaries,
      recentExpenses: recentExpenses ?? this.recentExpenses,
      totalAmount: totalAmount ?? this.totalAmount,
    );
  }

  @override
  List<Object?> get props => [
    loading,
    error,
    categorySummaries,
    recentExpenses,
    totalAmount,
  ];
}
