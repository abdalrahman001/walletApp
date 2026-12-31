import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/get_it/get_it.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/features/home/presentation/cubit/home_cubit.dart';
import 'package:walletapp/features/onboarding/presentation/views/splash_view.dart';
import 'package:walletapp/features/sign_in/presentation/views/sign_in_view.dart';
import 'package:walletapp/features/sign_up/presentation/views/sign_up_view.dart';
import 'package:walletapp/l10n/app_localizations.dart';

import 'features/add_expence/presentation/view/AddExpenseView.dart';
import 'features/home/presentation/views/home_view.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  setUpServiceLocator();
  runApp(BlocProvider(
    create: (context) => getIt<HomeCubit>(),
    child: MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilPlusInit(
      designSize: const Size(390, 890),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale('ar'),
        title: 'مصاريف',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: primaryColor)),
        home: const SplashView(),
      ),
    );
  }
}
