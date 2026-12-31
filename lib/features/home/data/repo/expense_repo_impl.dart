import 'package:walletapp/features/home/data/data_source/expense_data_source.dart';
import 'package:walletapp/features/home/data/models/Expense.dart';
import 'package:walletapp/features/home/domain/repo/expense_repo.dart';

class ExpenseRepoImpl implements ExpenseRepo {
  final ExpenseDataSource expenseDataSource;

  ExpenseRepoImpl({required this.expenseDataSource});

  @override
  Future<List<Expense>> getUserExpenses() async {
    return await expenseDataSource.getUserExpenses();
  }
}
