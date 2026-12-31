import 'package:walletapp/features/home/data/models/Expense.dart';

abstract class AddExpenseRepo {
  Future<bool> addExpense({required Expense expense});
}
