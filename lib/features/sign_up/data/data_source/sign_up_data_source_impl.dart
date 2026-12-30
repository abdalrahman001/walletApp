import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/features/sign_up/data/data_source/sign_up_data_source.dart';
import 'package:walletapp/features/sign_up/data/models/user_model.dart';

class SignUpDataSourceImpl implements SignUpDataSource {
  @override
  Future<User?> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(email:  email, password: password);
    credential.user!.updateDisplayName(name);
    saveUser(user: credential.user!);
    return credential.user;
  }

  Future<void> saveUser({required User user}) async {
    FirebaseFirestore.instance
        .collection(UserModel.tableName).doc(user.uid)
        .set(
          UserModel(
            id: user.uid,
            email: user.email!,
            name: user.displayName!,
          ).toMap(),
        );
  }
}
