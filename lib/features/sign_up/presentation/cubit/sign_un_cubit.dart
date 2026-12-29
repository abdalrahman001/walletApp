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
  final TextEditingController confirmPasswordController = TextEditingController();

  SignUnCubit({required this.signUpUseCase}) : super(SignUnState());

  final formKey = GlobalKey<FormState>();
  void signUp() {
    if (!formKey.currentState!.validate())return;
    if (passwordController.text != confirmPasswordController.text) {
      emit(state.copyWith(error: AppException('Passwords must match')));
    }

  }

}
