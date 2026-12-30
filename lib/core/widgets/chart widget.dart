import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';



class ExpenseItem {
  String name;
  double amount;
  double percentage;
  Color color;

  ExpenseItem({
    required this.name,
    required this.amount,
    required this.percentage,
    required this.color,
  });
}

class ExpenseDonutChart extends StatelessWidget {

  final List<ExpenseItem> items;
  const ExpenseDonutChart({
    super.key,
    required this.items,
  });


  @override
  Widget build(BuildContext context) {

    return SizedBox(
      width: 150.w,
      height: 150.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              startDegreeOffset: -90,
              sectionsSpace: 0,
              centerSpaceRadius: 150.r * 0.345,
              sections: [
                for (final item in items)
                  PieChartSectionData(
                    value: item.amount,
                    color: item.color,
                    radius: 150.r * 0.2,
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
  final ExpenseItem item;

  const ExpenseLegend({
    super.key,
    required this.item,
  });




  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: item.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.name,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 14),
                  ),
                ),
                SizedBox(
                  width: 90,
                  child: Text(
                    '${item.amount.toStringAsFixed(2)} جم ',
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 40,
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


