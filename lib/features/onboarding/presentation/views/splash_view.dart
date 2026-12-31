import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:walletapp/core/get_it/get_it.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/features/home/presentation/views/home_view.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:walletapp/features/sign_in/presentation/views/sign_in_view.dart';
import 'package:walletapp/gen/assets.gen.dart';

class SplashView extends StatelessWidget {
  final OnboardingCubit? cubit;

  const SplashView({super.key, this.cubit});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<OnboardingCubit>(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<OnboardingCubit, OnboardingState>(
            listenWhen: (p, c) => p.error != c.error && c.error != null,
            listener: (context, state) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: CommonTextWidget(
                    state.error.toString(),
                    color: Colors.white,
                  ),
                ),
              );
            },
          ),
          BlocListener<OnboardingCubit, OnboardingState>(
            listenWhen: (p, c) =>
                p.loggedIn != c.loggedIn && c.loggedIn != null,
            listener: (context, state) {
              if (state.loggedIn!) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeView()),
                );
              }else{
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SignInView()),
                );
              }
            },
          ),
        ],
        child: Scaffold(
          backgroundColor: primaryColor,
          body: Center(child: SvgPicture.asset(Assets.svg.wallet, width: 84.w)),
        ),
      ),
    );
  }
}
