import 'package:dartz/dartz.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/add_expence/domain/repo/add_expense_repo.dart';
import 'package:walletapp/features/home/data/models/Expense.dart';

class AddExpenseUseCase {
  final AddExpenseRepo addExpenseRepo;

  AddExpenseUseCase({required this.addExpenseRepo});

  Future<Either<AppException, bool>> call({required Expense expense}) async {
    try {
      return Right(await addExpenseRepo.addExpense(expense: expense));
    } on AppException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(AppException(e.toString()));
    }
  }
}
