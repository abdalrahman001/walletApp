import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/sign_up/data/models/user_model.dart';
import 'package:walletapp/features/sign_up/domain/repo/sign_up_repo.dart';

class SignUpUseCase {
  final SignUpRepo signUpRepo;

  SignUpUseCase({required this.signUpRepo});

  Future<Either<AppException, UserModel>> call({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      return Right(
        await signUpRepo.signUp(email: email, password: password, name: name),
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        return Left(AppException("The password provided is too weak."));
      } else if (e.code == 'email-already-in-use') {
        return Left(AppException("email already in use."));
      } else {
        return Left(AppException(e.toString()));
      }
    } on Exception catch (e) {
      return Left(AppException(e.toString()));
    }
  }
}
