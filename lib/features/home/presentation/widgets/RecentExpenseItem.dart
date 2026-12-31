import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';

class RecentExpenseItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String amount;
  final IconData icon;
  final Color iconColor;
  final bool showDivider;

  const RecentExpenseItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
    required this.iconColor,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),

          child: Row(
            children: [
              Container(
                width: 42.w,
                height: 42.h,

                decoration: BoxDecoration(
                  color: iconColor.withOpacity(.12),
                  shape: BoxShape.circle,
                ),

                child: Icon(icon, color: iconColor, size: 22.sp),
              ),

              SizedBox(width: 12.w),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  CommonTextWidget(
                    title,
                    size: 15.sp,
                    weight: FontWeight(600),
                  ),

                  SizedBox(height: 3.h),

                  CommonTextWidget(subtitle, size: 12.sp, color: Colors.grey),
                ],
              ),
              Spacer(),
              CommonTextWidget(amount, size: 15.sp, weight: FontWeight(600)),
            ],
          ),
        ),

      ],
    );
  }
}
