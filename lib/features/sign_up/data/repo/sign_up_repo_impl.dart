import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/sign_up/data/data_source/sign_up_data_source.dart';
import 'package:walletapp/features/sign_up/data/models/user_model.dart';
import 'package:walletapp/features/sign_up/domain/repo/sign_up_repo.dart';

class SignUpRepoImpl implements SignUpRepo{
  final SignUpDataSource signUpDataSource;

  SignUpRepoImpl({required this.signUpDataSource});

  @override
  Future<UserModel> signUp({required String email, required String password, required String name}) async {

    final user=await signUpDataSource.signUp(email: email, password: password,name: name);
    if(user==null){
      throw AppException('wrong Email or password');
    }
    return UserModel(name: user.displayName!, email: user.email!, id: user.uid);
  }

}