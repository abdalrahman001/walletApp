import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:walletapp/core/errors/errors.dart';
import 'package:walletapp/features/sign_up/domain/use_cases/sign_up_use_case.dart';
import 'package:walletapp/features/sign_up/presentation/cubit/sign_un_state.dart';

class SignUnCubit extends Cubit<SignUnState> {
  final SignUpUseCase signUpUseCase;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  SignUnCubit({required this.signUpUseCase}) : super(SignUnState());

  final formKey = GlobalKey<FormState>();

  Future<void> signUp() async {
    if (!formKey.currentState!.validate()) return;
    if (passwordController.text != confirmPasswordController.text) {
      emit(state.copyWith(error: AppException('Passwords must match')));
      return;
    }
    emit(state.copyWith(loading: true));

    final res = await signUpUseCase(
      email: emailController.text,
      password: passwordController.text,
      name: nameController.text,
    );

    res.fold((l) => emit(state.copyWith(error: l,loading:false)), (r) {
      emit(state.copyWith(success: true,loading: false));
    });
  }
}
