import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/gen/assets.gen.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 92.r,
                height: 92.r,
                padding: EdgeInsets.all(24.r),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(28.r),
                ),
                child: SvgPicture.asset(Assets.svg.wallet),
              ),
              SizedBox(height: 24.h),
              CommonTextWidget(
                'أهلاً بيك في مصاريف',
                size: 24.sp,
                weight: FontWeight.w800,
                color: const Color(0xFF0F172A),
                align: TextAlign.center,
              ),
              SizedBox(height: 10.h),
              CommonTextWidget(
                'تم تسجيل الدخول بنجاح. الشاشة الرئيسية لسه بتتبني، وهتلاقي هنا كل مصاريفك قريب.',
                size: 15.sp,
                color: const Color(0xFF64748B),
                align: TextAlign.center,
                lineHeight: 1.8,
                maxLines: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
