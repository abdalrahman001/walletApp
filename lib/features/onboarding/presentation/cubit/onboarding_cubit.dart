import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/onboarding/domain/usecases/get_current_user_use_case.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final GetCurrentUserUseCase getCurrentUserUseCase;

  OnboardingCubit({required this.getCurrentUserUseCase})
    : super(const OnboardingState()) {
    checkAuthStatus();
  }

  Future<void> checkAuthStatus() async {
    await Future.delayed(Duration(seconds: 2));
    final res = await getCurrentUserUseCase();
    res.fold(
      (l) => emit(state.copyWith(error: l)),
      (r) => emit(state.copyWith(loggedIn: r)),
    );
  }
}
