import 'package:walletapp/features/home/data/models/Expense.dart';

abstract class ExpenseRepo {
  Future<List<Expense>> getUserExpenses();
}
