import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/validators/validators.dart';
import 'package:walletapp/core/widgets/CustomTextField.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/core/widgets/custom_filled_button.dart';
import 'package:walletapp/features/sign_up/presentation/cubit/sign_un_cubit.dart';
import 'package:walletapp/features/sign_up/presentation/cubit/sign_un_state.dart';

class SignUpForm extends StatelessWidget {
  const SignUpForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: context
          .read<SignUnCubit>()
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
                "الاسم بالكامل",
                weight: FontWeight(600),
                size: 16.sp,
              ),
              SizedBox(height: 4.h),

              CustomTextField(
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(Icons.person_2_outlined),
                ),
                hintText: "أحمد محمود",
                color: scaffoldBackgroundColor,
                controller: context
                    .read<SignUnCubit>()
                    .nameController,
                validator: (v) => Validators.validateName(v),
              ),
              SizedBox(height: 16.h),

              CommonTextWidget(
                "البريد الإلكتروني",
                weight: FontWeight(600),
                size: 16.sp,
              ),
              SizedBox(height: 4.h),

              CustomTextField(
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(Icons.email_outlined),
                ),
                hintText: "ahmed@example.com",
                color: scaffoldBackgroundColor,
                controller: context
                    .read<SignUnCubit>()
                    .emailController,
                validator: (v) => Validators.validateEmail(v),
              ),
              SizedBox(height: 16.h),

              CommonTextWidget(
                'كلمة المرور',
                weight: FontWeight(600),
                size: 16.sp,
              ),
              SizedBox(height: 4.h),

              CustomTextField(
                validator: (v) => Validators.validatePassword(v),
                isPassword: true,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(Icons.lock_outline),
                ),
                hintText: "••••••••",
                color: scaffoldBackgroundColor,
                controller: context
                    .read<SignUnCubit>()
                    .passwordController,
              ),
              SizedBox(height: 16.h),

              CommonTextWidget(
                'تأكيد كلمة المرور',
                weight: FontWeight(600),
                size: 16.sp,
              ),
              SizedBox(height: 4.h),

              CustomTextField(
                validator: (v) => Validators.validatePassword(v),

                isPassword: true,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Icon(Icons.lock_outline),
                ),
                hintText: "••••••••",
                color: scaffoldBackgroundColor,
                controller: context
                    .read<SignUnCubit>()
                    .confirmPasswordController,
              ),
              SizedBox(height: 24.h,),
              BlocBuilder<SignUnCubit, SignUnState>(
                buildWhen: (p,c)=>c.loading!=p.loading,
                builder: (context, state) {
                  return CustomFilledButton(
                    isLoading:state.loading,
                    onPressed: () {
                      context.read<SignUnCubit>().signUp();
                    },
                    color: primaryColor,
                    width: double.infinity,
                    height: 50.h,
                    widget: CommonTextWidget(
                      size: 16.sp,
                      weight: FontWeight(600),
                      'إنشاء حساب',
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
