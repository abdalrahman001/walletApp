import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:walletapp/core/get_it/get_it.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/features/home/presentation/views/home_view.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_cubit.dart';
import 'package:walletapp/features/onboarding/presentation/cubit/onboarding_state.dart';
import 'package:walletapp/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:walletapp/gen/assets.gen.dart';

class SplashView extends StatelessWidget {
  final OnboardingCubit? cubit;

  const SplashView({super.key, this.cubit});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => (cubit ?? getIt<OnboardingCubit>())..checkAuthStatus(),
      child: BlocListener<OnboardingCubit, OnboardingState>(
        listener: (context, state) {
          switch (state.status) {
            case OnboardingStatus.authenticated:
              _open(context, const HomeView());
            case OnboardingStatus.unauthenticated:
            case OnboardingStatus.failure:
              _open(context, const OnboardingView());
            case OnboardingStatus.initial:
            case OnboardingStatus.loading:
              break;
          }
        },
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light.copyWith(
            statusBarColor: primaryColor,
            systemNavigationBarColor: primaryColor,
          ),
          child: Scaffold(
            backgroundColor: primaryColor,
            body: Center(
              child: SvgPicture.asset(Assets.svg.wallet, width: 84.w),
            ),
          ),
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget page) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (_, _, _) => page,
        transitionDuration: const Duration(milliseconds: 350),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }
}
