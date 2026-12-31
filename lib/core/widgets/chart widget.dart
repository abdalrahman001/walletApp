import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

import 'package:flutter/material.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/features/home/data/models/ExpenseCategory.dart';
import 'package:walletapp/features/home/data/models/category_summery.dart';

class ExpenseDonutChart extends StatelessWidget {
  final List<CategorySummery> items;

  const ExpenseDonutChart({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150.w,
      height: 130.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              startDegreeOffset: -90,
              sectionsSpace: 0,
              centerSpaceRadius: 120.r * 0.445,
              sections: [
                for (final item in items)
                  PieChartSectionData(
                    value: item.amount.toDouble(),
                    color: item.category.color,
                    radius: 130.r * 0.2,
                    showTitle: false,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ExpenseLegend extends StatelessWidget {
  final CategorySummery  item;

  const ExpenseLegend({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Container(
                width: 8.w,
                height: 8.h,
                decoration: BoxDecoration(
                  color: item.category.color,
                  shape: BoxShape.circle,
                ),
              ),
               SizedBox(width: 8.w),
              Expanded(
                child: CommonTextWidget(
                  item.category.name,
                  size: 14,
                ),
              ),
              SizedBox(
                width: 90.w,
                child: CommonTextWidget(
                  '${item.amount.toStringAsFixed(2)} جم ',
                  size: 14.sp,
                  weight: FontWeight.w600,
                  ),
                ),

               SizedBox(width: 8.w),
              SizedBox(
                width: 40.w,
                child: Text(
                  '${item.percentage.round()}%',
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.left,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
