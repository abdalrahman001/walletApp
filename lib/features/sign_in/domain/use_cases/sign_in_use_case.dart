import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/sign_in/domain/repo/sign_in_repo.dart';

class SignInUseCase {
  final SignInRepo signInRepo;

  SignInUseCase({required this.signInRepo});

  Future<Either<AppException, bool>> call({required String email, required String password}) async {
    try {
      return Right(await signInRepo.signIn(email: email, password: password));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found' || e.code == 'wrong-password') {
        return Left(AppException("Email or password not correct"));
      }else{
        return Left(AppException(e.toString()));

    }
    }
  }
}
