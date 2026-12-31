import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:intl/intl.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/features/add_expence/presentation/cubit/add_expence_cubit.dart';
import 'package:walletapp/features/add_expence/presentation/cubit/add_expence_state.dart';

class ExpenseDatePicker extends StatelessWidget {
  const ExpenseDatePicker({super.key});

  Future<void> _pickDate(BuildContext context) async {
    final cubit = context.read<AddExpenseCubit>();
    final picked = await showDatePicker(
      context: context,
      initialDate: cubit.state.date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      cubit.selectDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<AddExpenseCubit, AddExpenseState, DateTime>(
      selector: (state) => state.date,
      builder: (context, date) {
        final now = DateTime.now();
        final isToday =
            date.year == now.year &&
            date.month == now.month &&
            date.day == now.day;
        final formatted = DateFormat('d MMMM yyyy', 'ar').format(date);

        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          child: InkWell(
            onTap: () => _pickDate(context),
            borderRadius: BorderRadius.circular(16.r),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(color: textFieldBorderColor),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 18.sp,
                    color: primaryColor,
                  ),
                  SizedBox(width: 10.w),
                  Expanded(
                    child: CommonTextWidget(
                      isToday ? 'اليوم، $formatted' : formatted,
                      size: 14.sp,
                      weight: FontWeight.w600,
                    ),
                  ),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 15.sp,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
