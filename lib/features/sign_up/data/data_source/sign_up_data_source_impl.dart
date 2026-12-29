import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/features/sign_up/data/data_source/sign_up_data_source.dart';
import 'package:walletapp/features/sign_up/data/models/user_model.dart';

class SignUpDataSourceImpl implements SignUpDataSource {
  @override
  Future<User?> signUp({
    required String email,
    required String password,
  }) async {
    final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    return credential.user;

  }
}
