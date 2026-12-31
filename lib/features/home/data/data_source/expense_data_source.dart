import 'package:walletapp/features/home/data/models/Expense.dart';

abstract class ExpenseDataSource {
  Future<List<Expense>> getUserExpenses();
}
