import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/CustomTextField.dart';
import 'package:walletapp/core/widgets/common_app_bar.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/core/widgets/custom_filled_button.dart';
import 'package:walletapp/features/sign_in/presentation/views/sign_in_view.dart';
import 'package:walletapp/features/sign_up/presentation/widgets/SignUpForm.dart';
import 'package:walletapp/gen/assets.gen.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CommonAppBar(
        title: CommonTextWidget(
          'إنشاء حساب جديد',
          weight: FontWeight(700),
          size: 20.sp,
        ),
      ),
      backgroundColor: scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16).dm,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CommonTextWidget(
                'اعمل حساب عشان تحفظ نسخة احتياطية من مصاريفك وتزامنها تلقائياً لما النت يرجع.',
                maxLines: 2,
              ),
              SizedBox(height: 24.h),
              SignUpForm(),
              Spacer(),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonTextWidget('عندك حساب بالفعل؟ ', size: 12.sp),
                    TextButton(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      onPressed: () =>Navigator.push(context,MaterialPageRoute(builder: (context)=>SignInView())),
                      child: CommonTextWidget(
                        'تسجيل الدخول',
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
    );
  }
}

