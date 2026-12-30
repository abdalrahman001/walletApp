import 'package:firebase_auth/firebase_auth.dart';
import 'package:walletapp/features/onboarding/data/data_sources/auth_data_source.dart';

class AuthDataSourceImpl implements AuthDataSource {
  const AuthDataSourceImpl();

  @override
  Future<bool> isLoggedIn() async {
    await FirebaseAuth.instance.signOut();
    return FirebaseAuth.instance.currentUser != null;
  }
}
