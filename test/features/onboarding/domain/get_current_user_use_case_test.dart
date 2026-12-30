import 'package:flutter_test/flutter_test.dart';
import 'package:walletapp/features/onboarding/domain/repositories/auth_repository.dart';
import 'package:walletapp/features/onboarding/domain/usecases/get_current_user_use_case.dart';

class _FakeAuthRepository implements AuthRepository {
  final bool loggedIn;

  const _FakeAuthRepository({required this.loggedIn});

  @override
  Future<bool> isLoggedIn() async => loggedIn;
}

void main() {
  group('GetCurrentUserUseCase', () {
    test('returns the authentication status from the repository', () async {
      final loggedInUseCase = GetCurrentUserUseCase(
        const _FakeAuthRepository(loggedIn: true),
      );
      final loggedOutUseCase = GetCurrentUserUseCase(
        const _FakeAuthRepository(loggedIn: false),
      );

      expect(await loggedInUseCase(), isTrue);
      expect(await loggedOutUseCase(), isFalse);
    });
  });
}
