import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/chart%20widget.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/features/home/data/models/ExpenseCategory.dart';
import 'package:walletapp/features/home/data/models/category_summery.dart';

import '../widgets/RecentExpensesSection.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70.h ,
        actionsPadding: EdgeInsetsGeometry.directional(end: 16.w),
        title: CommonTextWidget('الرئيسية', size: 20, weight: FontWeight.bold),
        actions: [
          Material(
            borderRadius: BorderRadius.circular(30.r),
            color: Colors.white,
            elevation: 0.1,
            child: Padding(
              padding: const EdgeInsets.all(8.0).dm,
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_back_ios, size: 12.sp),
                    style: IconButton.styleFrom(
                      padding: EdgeInsets.all(4).dm,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: CommonTextWidget(
                      '${DateFormat('MMMM', 'ar').format(DateTime.now())} ${DateTime.now().year}',
                      size: 14.sp,
                      weight: FontWeight(600),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_forward_ios, size: 12.sp),
                    style: IconButton.styleFrom(
                      padding: EdgeInsets.all(4).dm,
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      backgroundColor: scaffoldBackgroundColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16).dm,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Material(
                borderRadius: BorderRadius.circular(16.r),
                elevation: 0.1,
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(15.0).dm,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CommonTextWidget('إجمالي مصاريف الشهر', size: 12.sp),
                          CommonTextWidget(
                            '65% من الميزانية',
                            size: 12.sp,
                            color: appGreen,
                            weight: FontWeight(600),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      CommonTextWidget(
                        lineHeight: 0.9,
                        '4,250 ج.م',
                        size: 22.sp,
                        weight: FontWeight(700),
                      ),
                      SizedBox(height: 12.h),
                      SizedBox(
                        height: 8,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: LinearProgressIndicator(
                            borderRadius: BorderRadius.circular(8).r,
                            value: 0.75,
                            backgroundColor: progressBarBackground,
                            valueColor: AlwaysStoppedAnimation(appGreen),
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CommonTextWidget('المصروف: 4,250 ج.م'),
                          CommonTextWidget('المتبقي: 2,250 ج.م'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Material(
                borderRadius: BorderRadius.circular(16.r),
                elevation: 0.1,
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16.0).dm,
                  child: Column(
                    children: [
                      ExpenseDonutChart(items: dummyCategorySummaries),
                      SizedBox(height: 16.h),
                      ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return ExpenseLegend(
                            item: dummyCategorySummaries[index],
                          );
                        },
                        itemCount: categories.length,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 16.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CommonTextWidget(
                    'آخر 5 مصاريف',
                    size: 16.sp,
                    weight: FontWeight(600),
                  ),

                  CommonTextWidget(
                    'عرض الكل',
                    size: 14.sp,
                    color: appGreen,
                    weight: FontWeight(600),
                  ),
                ],
              ),
              SizedBox(height: 12.h),

              RecentExpensesSection(),
              SizedBox(height: 40.h)
            ],
          ),
        ),
      ),
    );
  }
}

final List<ExpenseCategory> categories = [
  ExpenseCategory(
    id: 'food',
    name: 'أكل',
    colorValue: 0xFFF97316,
    icon: 'restaurant',
  ),
  ExpenseCategory(
    id: 'bills',
    name: 'فواتير',
    colorValue: 0xFF8B5CF6,
    icon: 'receipt_long',
  ),
  ExpenseCategory(
    id: 'shopping',
    name: 'تسوق',
    colorValue: 0xFFEC4899,
    icon: 'shopping_bag',
  ),
  ExpenseCategory(
    id: 'transportation',
    name: 'مواصلات',
    colorValue: 0xFF3B82F6,
    icon: 'directions_car',
  ),
  ExpenseCategory(
    id: 'health',
    name: 'صحة',
    colorValue: 0xFFEF4444,
    icon: 'favorite',
  ),
];

final List<CategorySummery> dummyCategorySummaries = [
  CategorySummery(category: categories[0], amount: 1445, percentage: 34),
  CategorySummery(category: categories[1], amount: 1105, percentage: 26),
  CategorySummery(category: categories[2], amount: 850, percentage: 20),
  CategorySummery(category: categories[3], amount: 510, percentage: 12),
  CategorySummery(category: categories[4], amount: 340, percentage: 8),
];
