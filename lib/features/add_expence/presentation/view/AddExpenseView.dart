import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/features/add_expence/presentation/cubit/add_expence_cubit.dart';
import 'package:walletapp/features/add_expence/presentation/widgets/ExpenseCategoryGrid.dart';

import '../../../../core/themes/colors.dart';
import '../../../../core/widgets/common_text_widget.dart';

class AddExpenseView extends StatelessWidget {

  const AddExpenseView({
    super.key,
  });


  @override
  Widget build(BuildContext context) {


    return BlocProvider(

      create: (context) => AddExpenseCubit(),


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

          padding:
          EdgeInsets.symmetric(horizontal: 16.w),


          child: SingleChildScrollView(

            child: Column(

              crossAxisAlignment:
              CrossAxisAlignment.start,


              children: [


                SizedBox(height: 20.h),



                CommonTextWidget(
                  'اختر التصنيف',
                  size: 16.sp,
                  weight: FontWeight.w600,
                ),



                SizedBox(height: 12.h),



                const ExpenseCategoryGrid(),



                SizedBox(height: 24.h),



                CommonTextWidget(
                  'المبلغ',
                  size: 16.sp,
                  weight: FontWeight.w600,
                ),


                SizedBox(height: 8.h),



                TextField(

                  keyboardType:
                  TextInputType.number,


                  decoration: InputDecoration(

                    hintText:
                    'ادخل المبلغ',

                    filled: true,

                    fillColor:
                    Colors.white,


                    border:
                    OutlineInputBorder(

                      borderRadius:
                      BorderRadius.circular(16.r),

                      borderSide:
                      BorderSide.none,

                    ),

                  ),

                ),


              ],
            ),
          ),
        ),
      ),
    );
  }
}