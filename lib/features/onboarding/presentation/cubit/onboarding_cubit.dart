import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:walletapp/features/onboarding/domain/usecases/get_current_user_use_case.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final GetCurrentUserUseCase getCurrentUserUseCase;

  OnboardingCubit({required this.getCurrentUserUseCase})
    : super(const OnboardingState.initial());

  Future<void> checkAuthStatus() async {
    emit(const OnboardingState.loading());

    try {
      final isLoggedIn = await getCurrentUserUseCase();
      if (isClosed) return;

      emit(
        isLoggedIn
            ? const OnboardingState.authenticated()
            : const OnboardingState.unauthenticated(),
      );
    } catch (_) {
      if (isClosed) return;

      emit(
        const OnboardingState.failure(
          'تعذر التحقق من حالة تسجيل الدخول. تأكد من اتصالك وحاول مرة أخرى.',
        ),
      );
    }
  }
}
