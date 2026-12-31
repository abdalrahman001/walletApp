import 'package:dartz/dartz.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/home/data/models/Expense.dart';
import 'package:walletapp/features/home/domain/repo/expense_repo.dart';

class GetUserExpensesUseCase {
  final ExpenseRepo expenseRepo;

  GetUserExpensesUseCase({required this.expenseRepo});

  Future<Either<AppException, List<Expense>>> call() async {
    try {
      return Right(await expenseRepo.getUserExpenses());
    } on AppException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(AppException(e.toString()));
    }
  }
}
