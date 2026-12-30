import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/validators/validators.dart';
import 'package:walletapp/core/widgets/CustomTextField.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/core/widgets/custom_filled_button.dart';
import 'package:walletapp/features/sign_in/presentation/cubit/sign_in_cubit.dart';
import 'package:walletapp/features/sign_in/presentation/cubit/sign_in_state.dart';

class SignInForm extends StatelessWidget {
  const SignInForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context
          .read<SignInCubit>()
          .formKey,
      child: Material(
        color: Colors.white,
        elevation: 0.1,
        borderRadius: BorderRadius.circular(10.r),

        child: Padding(
          padding: const EdgeInsets.all(16.0).dm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CommonTextWidget(
                "البريد الإلكتروني",
                weight: FontWeight(600),
                size: 16.sp,
              ),
              SizedBox(height: 4.h),

              CustomTextField(
                validator: (s) => Validators.validateEmail(s),
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(Icons.email_outlined),
                ),
                hintText: "ahmed@example.com",
                color: scaffoldBackgroundColor,
                controller: context
                    .read<SignInCubit>()
                    .emailController,

              ),
              SizedBox(height: 16.h),

              CommonTextWidget(

                'كلمة المرور',
                weight: FontWeight(600),
                size: 16.sp,
              ),
              SizedBox(height: 4.h),

              CustomTextField(
                validator: (s) => Validators.validatePassword(s),
                isPassword: true,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(Icons.lock_outline),
                ),
                hintText: "••••••••",
                color: scaffoldBackgroundColor,
                controller: context
                    .read<SignInCubit>()
                    .passwordController,
              ),
              Align(
                alignment: AlignmentGeometry.centerEnd,
                child: TextButton(
                  onPressed: () {},
                  child: CommonTextWidget(
                    'نسيت كلمة المرور؟',
                    color: primaryColor,
                  ),
                ),
              ),
              BlocBuilder<SignInCubit, SignInState>(
                buildWhen: (p,c)=>p.loading!=c.loading,
                builder: (context, state) {
                  print('Inside button with ${state.loading}');
                  return CustomFilledButton(
                    isLoading:state.loading,
                    onPressed: () {
                      context.read<SignInCubit>().signIn();
                    },
                    color: primaryColor,
                    width: double.infinity,
                    height: 50.h,
                    widget: CommonTextWidget(
                      size: 16.sp,
                      weight: FontWeight(600),
                      'تسجيل الدخول',
                      color: Colors.white,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
