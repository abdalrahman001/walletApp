import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/features/add_expence/presentation/cubit/add_expence_cubit.dart';
import 'package:walletapp/features/add_expence/presentation/cubit/add_expence_state.dart';

class AmountDisplayWidget extends StatelessWidget {
  const AmountDisplayWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16.r),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: textFieldBorderColor),
        ),
        child: Column(
          children: [
            CommonTextWidget(
              'المبلغ',
              size: 12.sp,
              color: Colors.grey,
            ),
            SizedBox(height: 4.h),
            BlocSelector<AddExpenseCubit, AddExpenseState, String>(
              selector: (state) => state.amount,
              builder: (context, amount) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    CommonTextWidget(
                      amount,
                      size: 28.sp,
                      weight: FontWeight.bold,
                      color: primaryColor,
                      lineHeight: 1.1,
                    ),
                    SizedBox(width: 6.w),
                    CommonTextWidget(
                      'ج.م',
                      size: 15.sp,
                      weight: FontWeight.w600,
                      color: primaryColor,
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
