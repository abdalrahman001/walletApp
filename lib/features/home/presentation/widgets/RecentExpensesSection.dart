import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/features/home/data/models/Expense.dart';
import 'package:walletapp/features/home/presentation/cubit/home_cubit.dart';
import 'package:walletapp/features/home/presentation/cubit/home_state.dart';

import 'RecentExpenseItem.dart';

class RecentExpensesSection extends StatelessWidget {
  const RecentExpensesSection({super.key});

  String _formatAmount(double amount) {
    return amount == amount.roundToDouble()
        ? amount.toStringAsFixed(0)
        : amount.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return BlocSelector<HomeCubit, HomeState, List<Expense>>(
      selector: (state) => state.recentExpenses,
      builder: (context, expenses) {
        if (expenses.isEmpty) {
          return CommonTextWidget(
            'لا توجد مصاريف بعد',
            size: 14.sp,
            color: Colors.grey,
          );
        }

        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          elevation: 0.2,
          child: Column(
            children: [
              for (var i = 0; i < expenses.length; i++)
                RecentExpenseItem(
                  title: expenses[i].category.name,
                  subtitle: expenses[i].description.isEmpty
                      ? expenses[i].title
                      : expenses[i].description,
                  amount: '${_formatAmount(expenses[i].amount)} ج.م',
                  icon: expenses[i].category.iconData,
                  iconColor: expenses[i].category.color,
                  showDivider: i != expenses.length - 1,
                ),
            ],
          ),
        );
      },
    );
  }
}
