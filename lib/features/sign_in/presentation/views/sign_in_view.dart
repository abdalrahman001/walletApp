import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:walletapp/core/get_it/get_it.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/validators/validators.dart';
import 'package:walletapp/core/widgets/CustomTextField.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/core/widgets/custom_filled_button.dart';
import 'package:walletapp/features/home/presentation/views/home_view.dart';
import 'package:walletapp/features/sign_in/presentation/cubit/sign_in_cubit.dart';
import 'package:walletapp/features/sign_in/presentation/cubit/sign_in_state.dart';
import 'package:walletapp/features/sign_in/presentation/widgets/SignInForm.dart';
import 'package:walletapp/features/sign_up/presentation/views/sign_up_view.dart';
import 'package:walletapp/gen/assets.gen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SignInCubit>(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<SignInCubit, SignInState>(
            listenWhen: (p, c) => c.error != p.error && c.error != null,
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
          BlocListener<SignInCubit, SignInState>(
            listenWhen: (p, c) => c.success != p.success,
            listener: (context, state) {
              print(state.success);
              print(state.loading);
              if (state.success!) {
                print("object");
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeView()),
                );
              }
            },
          ),
        ],
        child: Scaffold(
          backgroundColor: scaffoldBackgroundColor,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16).dm,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(16).dm,
                    decoration: BoxDecoration(
                      color: primaryColor,

                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: SvgPicture.asset(Assets.svg.wallet),
                  ),
                  CommonTextWidget(
                    "أهلاً بيك في مصاريف",
                    weight: FontWeight(700),
                    size: 20.sp,
                  ),
                  SizedBox(height: 8.h),
                  CommonTextWidget(
                    'سجل دخولك عشان تزامن مصاريفك على كل أجهزتك',
                  ),
                  SizedBox(height: 24.h),
                  SignInForm(),
                  Spacer(),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CommonTextWidget('لسه معندكش حساب؟ ', size: 12.sp),
                        TextButton(
                          style: TextButton.styleFrom(padding: EdgeInsets.zero),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignUpView(),
                            ),
                          ),
                          child: CommonTextWidget(
                            'إنشاء حساب',
                            color: primaryColor,
                            weight: FontWeight(600),
                            size: 14.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
