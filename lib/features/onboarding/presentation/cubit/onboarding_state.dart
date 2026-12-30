import 'package:equatable/equatable.dart';
import 'package:walletapp/core/errors/errors.dart';

class OnboardingState extends Equatable {
  final AppException? error;
  final bool? loggedIn;

  const OnboardingState({this.loggedIn, this.error});

  @override
  List<Object?> get props => [error, loggedIn];

  OnboardingState copyWith({AppException? error,bool? loggedIn}) =>OnboardingState(
      error: error??this.error,
    loggedIn: loggedIn??this.loggedIn
  );
}
