import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/svg.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/CustomTextField.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/core/widgets/custom_filled_button.dart';
import 'package:walletapp/features/sign_up/presentation/views/sign_up_view.dart';
import 'package:walletapp/gen/assets.gen.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only( left: 16, right: 16).dm,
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
              SizedBox(height: 8.h,),
              CommonTextWidget('سجل دخولك عشان تزامن مصاريفك على كل أجهزتك'),
              SizedBox(height:24.h),
              Material(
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
                        height: 50.h,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Icon(Icons.email_outlined),
                        ),
                        hintText: "ahmed@example.com",
                        color: scaffoldBackgroundColor,
                      ),
                      SizedBox(height: 16.h),

                      CommonTextWidget(
                        'كلمة المرور',
                        weight: FontWeight(600),
                        size: 16.sp,
                      ),
                      SizedBox(height: 4.h),

                      CustomTextField(
                        isPassword: true,
                        height: 50.h,
                        keyboardType: TextInputType.emailAddress,
                        prefixIcon: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Icon(Icons.lock_outline),
                        ),
                        hintText: "••••••••",
                        color: scaffoldBackgroundColor,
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
                      CustomFilledButton(
                        onPressed: () {},
                        color: primaryColor,
                        width: double.infinity,
                        height: 50.h,
                        widget: CommonTextWidget(
                          size: 16.sp,
                          weight: FontWeight(600),
                          'تسجيل الدخول',
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Spacer(),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CommonTextWidget('لسه معندكش حساب؟ ',size: 12.sp,),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,

                      ),
                      onPressed: () =>Navigator.push(context,MaterialPageRoute(builder: (context)=>SignUpView())),
                      child: CommonTextWidget('إنشاء حساب',color: primaryColor,weight: FontWeight(600),size: 14.sp,),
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
