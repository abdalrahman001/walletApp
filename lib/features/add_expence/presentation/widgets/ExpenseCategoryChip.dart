import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/features/home/data/models/ExpenseCategory.dart';

import '../../../../core/widgets/common_text_widget.dart';


class ExpenseCategoryChip extends StatelessWidget {

  final ExpenseCategory category;
  final bool selected;
  final VoidCallback onTap;


  const ExpenseCategoryChip({
    super.key,
    required this.category,
    required this.selected,
    required this.onTap,
  });


  @override
  Widget build(BuildContext context) {


    return GestureDetector(

      onTap: onTap,

      child: AnimatedContainer(

        duration: const Duration(milliseconds: 200),

        padding: EdgeInsets.symmetric(
          horizontal: 12.w,
          vertical: 10.h,
        ),


        decoration: BoxDecoration(

          color: selected
              ? category.color
              : category.color.withOpacity(.12),


          borderRadius: BorderRadius.circular(12.r),

        ),


        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(
              category.iconData,
              size: 22.sp,
              color: selected
                  ? Colors.white
                  : category.color,
            ),


            SizedBox(height: 6.h),


            CommonTextWidget(
              category.name,
              size: 12.sp,
              color: selected
                  ? Colors.white
                  : Colors.black,
              weight: FontWeight.w600,
            ),

          ],
        ),
      ),
    );
  }
}