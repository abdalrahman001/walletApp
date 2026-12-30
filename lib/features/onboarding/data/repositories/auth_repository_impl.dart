import 'package:walletapp/features/onboarding/data/data_sources/auth_data_source.dart';
import 'package:walletapp/features/onboarding/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthDataSource dataSource;

  const AuthRepositoryImpl({required this.dataSource});

  @override
  Future<bool> isLoggedIn() {
    return dataSource.isLoggedIn();
  }
}
