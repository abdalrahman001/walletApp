import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/features/sign_up/data/models/user_model.dart';

abstract class SignUpDataSource {
  Future<User?> signUp({required String email,required String password,required String name});
}