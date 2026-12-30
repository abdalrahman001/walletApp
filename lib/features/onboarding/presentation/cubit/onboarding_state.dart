import 'package:equatable/equatable.dart';

enum OnboardingStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  failure,
}

class OnboardingState extends Equatable {
  final OnboardingStatus status;
  final String? errorMessage;

  const OnboardingState._({required this.status, this.errorMessage});

  const OnboardingState.initial() : this._(status: OnboardingStatus.initial);

  const OnboardingState.loading() : this._(status: OnboardingStatus.loading);

  const OnboardingState.authenticated()
    : this._(status: OnboardingStatus.authenticated);

  const OnboardingState.unauthenticated()
    : this._(status: OnboardingStatus.unauthenticated);

  const OnboardingState.failure([String? message])
    : this._(status: OnboardingStatus.failure, errorMessage: message);

  @override
  List<Object?> get props => [status, errorMessage];
}
