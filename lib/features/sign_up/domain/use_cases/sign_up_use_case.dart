import 'package:dartz/dartz.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/sign_up/data/models/user_model.dart';
import 'package:walletapp/features/sign_up/domain/repo/sign_up_repo.dart';

class SignUpUseCase {
  final SignUpRepo signUpRepo;

  SignUpUseCase({required this.signUpRepo});
  Future<Either<AppException, UserModel>>call({required String email,required String password}) async {
    try{
      return Right(await signUpRepo.signUp(email: email, password: password));
    }on Exception catch(e){
      return Left(AppException(e.toString()));
    }
  }
}