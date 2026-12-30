import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/chart%20widget.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/core/widgets/custom_filled_button.dart';
import 'package:walletapp/gen/assets.gen.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16).dm,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Material(
                elevation: 0.1,
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(16.0).dm,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CommonTextWidget('إجمالي مصاريف الشهر', size: 14.sp),
                          CommonTextWidget(
                            'إجمالي مصاريف الشهر',
                            size: 12.sp,
                            color: appGreen,
                            weight: FontWeight(600),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h,),
                      CommonTextWidget('4,250 ج.م', size: 24.sp,weight: FontWeight(700),),
                      SizedBox(height: 16.h,),
                      SizedBox(
                        height: 10,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: LinearProgressIndicator(
                            value: 0.75,
                            backgroundColor: appGreen,
                            valueColor: const AlwaysStoppedAnimation(Colors.green),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              ExpenseDonutChart(items: _items),
              SizedBox(
                height: 150.h,
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    return ExpenseLegend(item: _items[index]);
                  },
                  itemCount: _items.length,
                ),
              ),
              // CustomFilledButton(
              //   widget: CommonTextWidget(text),
              // )
            ],
          ),
        ),
      ),
    );
  }
}

final List<ExpenseItem> _items = [
  ExpenseItem(
    name: 'أكل',
    amount: 1445,
    percentage: 50,
    color: Color(0xFFF97316),
  ),
  ExpenseItem(
    name: 'فواتير',
    amount: 1105,
    percentage: 26,
    color: Color(0xFF8B5CF6),
  ),
  ExpenseItem(
    name: 'تسوق',
    amount: 850,
    percentage: 30,
    color: Color(0xFFEC4899),
  ),
  ExpenseItem(
    name: 'مواصلات',
    amount: 510,
    percentage: 12,
    color: Color(0xFF3B82F6),
  ),
  ExpenseItem(
    name: 'صحة',
    amount: 340,
    percentage: 5,
    color: Color(0xFFEF4444),
  ),
];
