import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/get_it/get_it.dart';
import 'package:walletapp/features/add_expence/presentation/cubit/add_expence_cubit.dart';
import 'package:walletapp/features/add_expence/presentation/cubit/add_expence_state.dart';
import 'package:walletapp/features/add_expence/presentation/widgets/AmountDisplayWidget.dart';
import 'package:walletapp/features/add_expence/presentation/widgets/ExpenseCategoryGrid.dart';
import 'package:walletapp/features/add_expence/presentation/widgets/ExpenseDatePicker.dart';
import 'package:walletapp/features/add_expence/presentation/widgets/ExpenseKeypad.dart';
import 'package:walletapp/features/home/presentation/cubit/home_cubit.dart';

import '../../../../core/themes/colors.dart';
import '../../../../core/widgets/CustomTextField.dart';
import '../../../../core/widgets/common_text_widget.dart';
import '../../../../core/widgets/custom_filled_button.dart';

class AddExpenseView extends StatelessWidget {
  const AddExpenseView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AddExpenseCubit>(),

      child: MultiBlocListener(
        listeners: [
          BlocListener<AddExpenseCubit, AddExpenseState>(
            listenWhen: (p, c) =>
                c.success == true && p.success != true,

            listener: (context, state)  {
               if (state.success == true) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: appGreen,
                    content: CommonTextWidget(
                      'تم إضافة المصروف',
                      color: Colors.white,
                    ),
                  ),
                );
                 getIt<HomeCubit>().getExpenses();
                Navigator.pop(context);
              }else{
                 ScaffoldMessenger.of(context).showSnackBar(
                   SnackBar(
                     backgroundColor: Colors.red,
                     content: CommonTextWidget(
                       'فشل في اضافه المصروف',
                       color: Colors.white,
                     ),
                   ),
                 );
               }
            },
          ),
          BlocListener<AddExpenseCubit, AddExpenseState>(
              listenWhen: (p, c) =>
              c.error != p.error && c.error != null,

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
        ],
        child: Scaffold(
          backgroundColor: scaffoldBackgroundColor,

          appBar: AppBar(
            title: CommonTextWidget(
              'إضافة مصروف',
              size: 20.sp,
              weight: FontWeight.bold,
            ),

            centerTitle: true,
          ),

          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),

            child: Column(
              children: [
                SizedBox(height: 8.h),

                const AmountDisplayWidget(),

                SizedBox(height: 12.h),

                CommonTextWidget(
                  'اختر التصنيف',
                  size: 14.sp,
                  weight: FontWeight.w600,
                ),

                SizedBox(height: 8.h),

                const ExpenseCategoryGrid(),

                SizedBox(height: 12.h),

                const ExpenseDatePicker(),

                SizedBox(height: 10.h),

                CustomTextField(
                  hintText: 'ملاحظة (اختياري، حتى 100 حرف)',
                  color: Colors.white,
                  borderRadius: 16,
                  width: double.infinity,
                  height: 44.h,
                  size: 13.sp,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 10.h,
                  ),
                  inputFormatters: [LengthLimitingTextInputFormatter(100)],
                  onChanged: (value) {
                    context.read<AddExpenseCubit>().updateNote(value);
                  },
                ),

                SizedBox(height: 10.h),

                const ExpenseKeypad(),

                SizedBox(height: 10.h),

                BlocSelector<AddExpenseCubit, AddExpenseState, bool>(
                  selector: (state) => state.loading,
                  builder: (context, loading) {
                    return CustomFilledButton(
                      onPressed: () {
                        context.read<AddExpenseCubit>().addExpense();
                      },
                      isLoading: loading,
                      color: primaryColor,
                      width: double.infinity,
                      height: 46.h,
                      widget: CommonTextWidget(
                        'حفظ',
                        size: 16.sp,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    );
                  },
                ),

                SizedBox(height: 8.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
