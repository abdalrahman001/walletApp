import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';

class OnboardingPageData {
  final IconData icon;
  final IconData badgeIcon;
  final String badgeText;
  final String title;
  final String description;

  const OnboardingPageData({
    required this.icon,
    required this.badgeIcon,
    required this.badgeText,
    required this.title,
    required this.description,
  });
}

class OnboardingPage extends StatelessWidget {
  final OnboardingPageData data;

  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 8.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _OnboardingIllustration(data: data),
            SizedBox(height: 36.h),
            CommonTextWidget(
              data.title,
              size: 26.sp,
              weight: FontWeight.w800,
              color: const Color(0xFF0F172A),
              align: TextAlign.center,
              lineHeight: 1.4,
              maxLines: 2,
            ),
            SizedBox(height: 12.h),
            CommonTextWidget(
              data.description,
              size: 15.sp,
              weight: FontWeight.w400,
              color: const Color(0xFF64748B),
              align: TextAlign.center,
              lineHeight: 1.8,
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingIllustration extends StatelessWidget {
  final OnboardingPageData data;

  const _OnboardingIllustration({required this.data});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300.h,
      width: double.infinity,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 252.r,
            height: 252.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor.withValues(alpha: 0.06),
            ),
          ),
          Container(
            width: 190.r,
            height: 190.r,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: primaryColor.withValues(alpha: 0.1),
            ),
          ),
          Positioned(
            bottom: 36.h,
            right: 26.w,
            child: Container(
              width: 46.r,
              height: 46.r,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF59E0B).withValues(alpha: 0.16),
              ),
            ),
          ),
          Container(
            width: 124.r,
            height: 124.r,
            decoration: BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.circular(36.r),
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withValues(alpha: 0.3),
                  blurRadius: 30,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Icon(data.icon, size: 60.r, color: Colors.white),
          ),
          Positioned(
            top: 42.h,
            right: 20.w,
            child: _FloatingBadge(icon: data.badgeIcon, text: data.badgeText),
          ),
        ],
      ),
    );
  }
}

class _FloatingBadge extends StatelessWidget {
  final IconData icon;
  final String text;

  const _FloatingBadge({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20.r, color: primaryColor),
          SizedBox(width: 8.w),
          CommonTextWidget(
            text,
            size: 13.sp,
            weight: FontWeight.w700,
            color: const Color(0xFF0F172A),
          ),
        ],
      ),
    );
  }
}
