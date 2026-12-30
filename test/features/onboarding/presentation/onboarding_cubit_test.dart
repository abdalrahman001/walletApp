import 'package:flutter_test/flutter_test.dart';
import 'package:walletapp/features/onboarding/domain/repositories/auth_repository.dart';
import 'package:walletapp/features/onboarding/domain/usecases/get_current_user_use_case.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_state.dart';

class _FakeAuthRepository implements AuthRepository {
  final bool loggedIn;
  final Object? error;

  const _FakeAuthRepository({this.loggedIn = false, this.error});

  @override
  Future<bool> isLoggedIn() async {
    if (error != null) throw error!;
    return loggedIn;
  }
}

OnboardingCubit _buildCubit(_FakeAuthRepository repository) {
  return OnboardingCubit(
    getCurrentUserUseCase: GetCurrentUserUseCase(repository),
  );
}

void main() {
  group('OnboardingCubit', () {
    test('starts in the initial state', () {
      final cubit = _buildCubit(const _FakeAuthRepository());

      expect(cubit.state, const OnboardingState.initial());
    });

    test('emits authenticated when a user is logged in', () async {
      final cubit = _buildCubit(const _FakeAuthRepository(loggedIn: true));

      expectLater(
        cubit.stream,
        emitsInOrder([
          const OnboardingState.loading(),
          const OnboardingState.authenticated(),
        ]),
      );

      await cubit.checkAuthStatus();
      await cubit.close();
    });

    test('emits unauthenticated when there is no logged-in user', () async {
      final cubit = _buildCubit(const _FakeAuthRepository(loggedIn: false));

      expectLater(
        cubit.stream,
        emitsInOrder([
          const OnboardingState.loading(),
          const OnboardingState.unauthenticated(),
        ]),
      );

      await cubit.checkAuthStatus();
      await cubit.close();
    });

    test('emits a failure state when the use case throws', () async {
      final cubit = _buildCubit(
        _FakeAuthRepository(error: Exception('network error')),
      );

      expectLater(
        cubit.stream,
        emitsInOrder([
          const OnboardingState.loading(),
          isA<OnboardingState>()
              .having(
                (state) => state.status,
                'status',
                OnboardingStatus.failure,
              )
              .having((state) => state.errorMessage, 'errorMessage', isNotNull),
        ]),
      );

      await cubit.checkAuthStatus();
      await cubit.close();
    });
  });
}
