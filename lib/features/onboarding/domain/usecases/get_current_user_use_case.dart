import 'package:dartz/dartz.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/onboarding/domain/repositories/auth_repository.dart';

class GetCurrentUserUseCase {
  final AuthRepository repository;

  const GetCurrentUserUseCase({required this.repository});

  Future<Either<AppException,bool>> call() async{
    try {
      return Right(await repository.isLoggedIn());
    }on Exception catch(e){
      return Left(AppException(e.toString()));
    }
  }
}
