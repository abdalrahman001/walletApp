import 'package:walletapp/features/home/data/models/Expense.dart';

abstract class AddExpenseDataSource {
  Future<bool> addExpense({required Expense expense});
}
