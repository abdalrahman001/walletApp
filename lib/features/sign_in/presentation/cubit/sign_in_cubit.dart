import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:walletapp/features/sign_in/domain/use_cases/sign_in_use_case.dart';
import 'package:walletapp/features/sign_in/presentation/cubit/sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit({required this.signInUseCase}) : super(SignInState());
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final SignInUseCase signInUseCase;
  final formKey = GlobalKey<FormState>();

  Future<void> signIn() async {
    if (!formKey.currentState!.validate()) return;
    emit(state.copyWith(loading: true));
    final res = await signInUseCase(
      email: emailController.text,
      password: passwordController.text,
    );
    res.fold(
      (l) {
        emit(state.copyWith(error: l, loading: false));},
      (r) {
        emit(state.copyWith(success: r, loading: false));},
    );
  }
}
