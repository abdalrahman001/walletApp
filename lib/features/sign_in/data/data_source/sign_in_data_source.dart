import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/features/sign_up/data/models/user_model.dart';

abstract class SignInDataSource {
  Future<bool> signIn({required String email,required String password});
}