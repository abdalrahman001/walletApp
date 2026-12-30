import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/sign_in/data/data_source/sign_in_data_source.dart';
import 'package:walletapp/features/sign_in/domain/repo/sign_in_repo.dart';

class SignInRepoImpl implements SignInRepo {
  final SignInDataSource signInDataSource;

  SignInRepoImpl({required this.signInDataSource});

  @override
  Future<bool> signIn({required String email, required String password}) async {

    return await signInDataSource.signIn(email: email, password: password);

  }
}