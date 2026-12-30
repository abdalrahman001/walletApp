import 'package:walletapp/features/onboarding/domain/repositories/auth_repository.dart';

class GetCurrentUserUseCase {
  final AuthRepository repository;

  const GetCurrentUserUseCase(this.repository);

  Future<bool> call() {
    return repository.isLoggedIn();
  }
}
