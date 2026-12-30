
import 'package:equatable/equatable.dart';
import 'package:walletapp/core/errors/errors.dart';

class SignUnState extends Equatable{
  final bool? success;
  final AppException? error;

  bool loading;
   SignUnState({this.success,this.error,this.loading=false});


  SignUnState copyWith({ bool? success,AppException? error,bool? loading})=>SignUnState(
    success: success??this.success,
    error: error??this.error,
    loading: loading??this.loading
  );
  @override
  // TODO: implement props
  List<Object?> get props => [
    success,
    error,
  ];
}
