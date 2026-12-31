import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:intl/intl.dart';
import 'package:walletapp/core/get_it/get_it.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/chart%20widget.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/features/add_expence/presentation/view/AddExpenseView.dart';
import 'package:walletapp/features/home/data/models/ExpenseCategory.dart';
import 'package:walletapp/features/home/presentation/cubit/home_cubit.dart';
import 'package:walletapp/features/home/presentation/cubit/home_state.dart';
import 'package:walletapp/features/home/presentation/widgets/RecentExpensesSection.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70.h,
        actionsPadding: EdgeInsetsGeometry.directional(end: 16.w),
        title: CommonTextWidget(
          'الرئيسية',
          size: 20,
          weight: FontWeight.bold,
        ),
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
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddExpenseView()),
          );
        },
        backgroundColor: primaryColor,
        child: Icon(Icons.add, size: 24.sp, color: Colors.white),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16).dm,
        child: BlocConsumer<HomeCubit, HomeState>(
          listenWhen: (p, c) => c.error != null && c.error != p.error,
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
          buildWhen: (p, c) => p.loading != c.loading,
          builder: (context, state) {
            if (state.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            return SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Material(
                    borderRadius: BorderRadius.circular(16.r),
                    elevation: 0.1,
                    color: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0).dm,
                      child: BlocSelector<HomeCubit, HomeState, double>(
                        selector: (state) {
                          return state.totalAmount;
                        },
                        builder: (context, totalAmount) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CommonTextWidget(
                                    'إجمالي مصاريف الشهر',
                                    size: 12.sp,
                                  ),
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
                                '$totalAmount  ج.م',
                                size: 22.sp,
                                weight: FontWeight(700),
                              ),

                              SizedBox(height: 12.h),
                              SizedBox(
                                height: 8.h,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: LinearProgressIndicator(
                                    color: appGreen,
                                    borderRadius: BorderRadius.circular(8).r,
                                    value: 0.75,
                                    backgroundColor: progressBarBackground,
                                  ),
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  CommonTextWidget(
                                    'المصروف: ${totalAmount} ج.م',
                                  ),
                                  CommonTextWidget('المتبقي: 2,250 ج.م'),
                                ],
                              ),
                            ],
                          );
                        },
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
                      child: BlocBuilder<HomeCubit, HomeState>(
                        buildWhen: (p, c) =>
                            p.categorySummaries != c.categorySummaries,
                        builder: (context, state) {
                          return Column(
                            children: [
                              ExpenseDonutChart(
                                items: state.categorySummaries,
                              ),
                              SizedBox(height: 16.h),
                              ListView.builder(
                                padding: EdgeInsets.zero,
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (context, index) {
                                  return ExpenseLegend(
                                    item: state.categorySummaries[index],
                                  );
                                },
                                itemCount: state.categorySummaries.length,
                              ),
                            ],
                          );
                        },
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
                  const RecentExpensesSection(),
                  SizedBox(height: 40.h),
                ],
              ),
            );
          },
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
