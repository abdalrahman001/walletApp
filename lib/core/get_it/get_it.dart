import 'package:get_it/get_it.dart';
import 'package:walletapp/features/sign_up/data/data_source/sign_up_data_source.dart';
import 'package:walletapp/features/sign_up/data/data_source/sign_up_data_source_impl.dart';
import 'package:walletapp/features/sign_up/data/repo/sign_up_repo_impl.dart';
import 'package:walletapp/features/sign_up/domain/repo/sign_up_repo.dart';
import 'package:walletapp/features/sign_up/domain/use_cases/sign_up_use_case.dart';

final getIt=GetIt.instance;
void setUpServiceLocator(){
  getIt.registerFactory<SignUpDataSource>(()=>SignUpDataSourceImpl());
  getIt.registerFactory<SignUpRepo>(()=>SignUpRepoImpl(signUpDataSource: getIt()));
  getIt.registerFactory<SignUpUseCase>(() => SignUpUseCase(signUpRepo: getIt()),);
}