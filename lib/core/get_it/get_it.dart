import 'package:get_it/get_it.dart';
import 'package:walletapp/features/onboarding/data/data_sources/auth_data_source.dart';
import 'package:walletapp/features/onboarding/data/data_sources/auth_data_source_impl.dart';
import 'package:walletapp/features/onboarding/data/repositories/auth_repository_impl.dart';
import 'package:walletapp/features/onboarding/domain/repositories/auth_repository.dart';
import 'package:walletapp/features/onboarding/domain/usecases/get_current_user_use_case.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:walletapp/features/sign_in/data/data_source/sign_in_data_source.dart';
import 'package:walletapp/features/sign_in/data/data_source/sign_in_data_source_impl.dart';
import 'package:walletapp/features/sign_in/data/repo/sign_in_repo_impl.dart';
import 'package:walletapp/features/sign_in/domain/repo/sign_in_repo.dart';
import 'package:walletapp/features/sign_in/domain/use_cases/sign_in_use_case.dart';
import 'package:walletapp/features/sign_in/presentation/cubit/sign_in_cubit.dart';
import 'package:walletapp/features/sign_up/data/data_source/sign_up_data_source.dart';
import 'package:walletapp/features/sign_up/data/data_source/sign_up_data_source_impl.dart';
import 'package:walletapp/features/sign_up/data/repo/sign_up_repo_impl.dart';
import 'package:walletapp/features/sign_up/domain/repo/sign_up_repo.dart';
import 'package:walletapp/features/sign_up/domain/use_cases/sign_up_use_case.dart';
import 'package:walletapp/features/sign_up/presentation/cubit/sign_un_cubit.dart';

final getIt = GetIt.instance;

void setUpServiceLocator() {

  getIt.registerFactory<SignUpDataSource>(() => SignUpDataSourceImpl());
  getIt.registerFactory<SignUpRepo>(() => SignUpRepoImpl(signUpDataSource: getIt()),);
  getIt.registerFactory<SignUpUseCase>(() => SignUpUseCase(signUpRepo: getIt()),);
  getIt.registerFactory<SignUnCubit>(()=>SignUnCubit(signUpUseCase: getIt()),);

  getIt.registerFactory<SignInDataSource>(() =>SignInDataSourceImpl());
  getIt.registerFactory<SignInRepo>(() => SignInRepoImpl(signInDataSource: getIt()),);
  getIt.registerFactory<SignInUseCase>(() => SignInUseCase(signInRepo: getIt()),);
  getIt.registerFactory<SignInCubit>(()=>SignInCubit(signInUseCase: getIt()),);

  getIt.registerFactory<AuthDataSource>(() =>AuthDataSourceImpl());
  getIt.registerFactory<AuthRepository>(() => AuthRepositoryImpl(dataSource: getIt()),);
  getIt.registerFactory<GetCurrentUserUseCase>(() => GetCurrentUserUseCase(repository: getIt()),);
  getIt.registerFactory<OnboardingCubit>(()=>OnboardingCubit(getCurrentUserUseCase: getIt()),);
}
