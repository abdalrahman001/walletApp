
 import 'package:equatable/equatable.dart';
import 'package:walletapp/core/errors/errors.dart';

class SignInState extends Equatable{
  final bool? success;
  final AppException? error;

  const SignInState({ this.success, this.error});
  SignInState copyWith({
    bool? success,
    AppException? error,
  }) {
    return SignInState(
      success: success ?? this.success,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
    success,
    error,
  ];
}

