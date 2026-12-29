
import 'package:equatable/equatable.dart';
import 'package:walletapp/core/errors/errors.dart';

class SignUnState extends Equatable{
  final bool? success;
  final AppException? error;
  const SignUnState({this.success,this.error});


  SignUnState copyWith({ bool? success,AppException? error})=>SignUnState(
    success: success??this.success,
    error: error??this.error,
  );
  @override
  // TODO: implement props
  List<Object?> get props => [
    success,
    error,
  ];
}
