import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:walletapp/features/sign_in/presentation/cubit/sign_in_state.dart';

class SignInCubit extends Cubit<SignInState> {
  SignInCubit() : super(SignInState());
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  void signIn() {
    if (!formKey.currentState!.validate())return;
    emit(state.copyWith(success: true));
  }
}
