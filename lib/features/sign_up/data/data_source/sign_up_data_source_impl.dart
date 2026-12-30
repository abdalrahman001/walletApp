import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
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
    await credential.user!.updateDisplayName(name);
    await  saveUser(user: credential.user!,name: name);
    return credential.user;
  }

  Future<void> saveUser({required User user,required String name}) async {
    try {
      print('Attempting to write to collection: ${UserModel.tableName}');

      await FirebaseFirestore.instance
          .collection(UserModel.tableName)
          .doc(user.uid)
          .set(
        UserModel(
          id: user.uid,
          email: user.email!,
          name: name,
        ).toMap(),
      );

      print('Firestore write succeeded!');
    } catch (e, stackTrace) {
      print('Firestore write failed with error: $e');
      print(stackTrace);
    }
  }

}
