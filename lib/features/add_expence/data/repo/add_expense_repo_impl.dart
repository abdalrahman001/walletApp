import 'package:walletapp/features/add_expence/data/data_source/add_expense_data_source.dart';
import 'package:walletapp/features/add_expence/domain/repo/add_expense_repo.dart';
import 'package:walletapp/features/home/data/models/Expense.dart';

class AddExpenseRepoImpl implements AddExpenseRepo {
  final AddExpenseDataSource addExpenseDataSource;

  AddExpenseRepoImpl({required this.addExpenseDataSource});

  @override
  Future<bool> addExpense({required Expense expense}) async {
    return await addExpenseDataSource.addExpense(expense: expense);
  }
}
