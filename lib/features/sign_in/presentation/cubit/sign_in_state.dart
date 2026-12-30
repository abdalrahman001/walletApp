
 import 'package:equatable/equatable.dart';
import 'package:walletapp/core/errors/errors.dart';

class SignInState extends Equatable{
  final bool? success;
  final bool loading;
  final AppException? error;

  const SignInState({ this.success, this.error,this.loading=false});
  SignInState copyWith({
    bool? success,
    AppException? error,  bool? loading ,
  }) {
    return SignInState(
      success: success ?? this.success,
      error: error ?? this.error,
      loading: loading??this.loading
    );
  }

  @override
  List<Object?> get props => [
    success,
    error,
    loading
  ];
}

