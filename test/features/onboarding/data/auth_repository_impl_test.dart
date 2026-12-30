import 'package:flutter_test/flutter_test.dart';
import 'package:walletapp/features/onboarding/data/data_sources/auth_data_source.dart';
import 'package:walletapp/features/onboarding/data/repositories/auth_repository_impl.dart';

class _FakeAuthDataSource implements AuthDataSource {
  final bool loggedIn;

  const _FakeAuthDataSource({required this.loggedIn});

  @override
  Future<bool> isLoggedIn() async => loggedIn;
}

void main() {
  group('AuthRepositoryImpl', () {
    test('returns true when the data source has a signed-in user', () async {
      final repository = AuthRepositoryImpl(
        const _FakeAuthDataSource(loggedIn: true),
      );

      expect(await repository.isLoggedIn(), isTrue);
    });

    test('returns false when the data source has no signed-in user', () async {
      final repository = AuthRepositoryImpl(
        const _FakeAuthDataSource(loggedIn: false),
      );

      expect(await repository.isLoggedIn(), isFalse);
    });
  });
}
