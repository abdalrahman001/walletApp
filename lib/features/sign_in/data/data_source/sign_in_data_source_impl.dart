import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/features/sign_in/data/data_source/sign_in_data_source.dart';

class SignInDataSourceImpl implements SignInDataSource {
  @override
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return true;
  }
}