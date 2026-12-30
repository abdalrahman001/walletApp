import 'package:get_it/get_it.dart';
import 'package:walletapp/features/onboarding/data/data_sources/auth_data_source.dart';
import 'package:walletapp/features/onboarding/data/data_sources/auth_data_source_impl.dart';
import 'package:walletapp/features/onboarding/data/repositories/auth_repository_impl.dart';
import 'package:walletapp/features/onboarding/domain/repositories/auth_repository.dart';
import 'package:walletapp/features/onboarding/domain/usecases/get_current_user_use_case.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:walletapp/features/sign_up/data/data_source/sign_up_data_source.dart';
import 'package:walletapp/features/sign_up/data/data_source/sign_up_data_source_impl.dart';
import 'package:walletapp/features/sign_up/data/repo/sign_up_repo_impl.dart';
import 'package:walletapp/features/sign_up/domain/repo/sign_up_repo.dart';
import 'package:walletapp/features/sign_up/domain/use_cases/sign_up_use_case.dart';

final getIt = GetIt.instance;

void setUpServiceLocator() {
  // Onboarding
  getIt.registerLazySingleton<AuthDataSource>(() => const AuthDataSourceImpl());
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt()),
  );
  getIt.registerLazySingleton<GetCurrentUserUseCase>(
    () => GetCurrentUserUseCase(getIt()),
  );
  getIt.registerFactory<OnboardingCubit>(
    () => OnboardingCubit(getCurrentUserUseCase: getIt()),
  );

  // Sign up
  getIt.registerFactory<SignUpDataSource>(() => SignUpDataSourceImpl());
  getIt.registerFactory<SignUpRepo>(
    () => SignUpRepoImpl(signUpDataSource: getIt()),
  );
  getIt.registerFactory<SignUpUseCase>(
    () => SignUpUseCase(signUpRepo: getIt()),
  );
}
