import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/features/add_expence/presentation/cubit/add_expence_cubit.dart';
import 'package:walletapp/features/add_expence/presentation/cubit/add_expence_state.dart';
import 'package:walletapp/features/home/presentation/views/home_view.dart';

import 'ExpenseCategoryChip.dart';

class ExpenseCategoryGrid extends StatelessWidget {
  const ExpenseCategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddExpenseCubit, AddExpenseState>(
      builder: (context, state) {
        return GridView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),

          itemCount: categories.length,

          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: 8.h,
            crossAxisSpacing: 16.w,
            childAspectRatio: 1,

          ),

          itemBuilder: (context, index) {
            final category = categories[index];

            return ExpenseCategoryChip(
              category: category,
              selected: state.selectedCategory.id == category.id,

              onSelected: (_) {
                context.read<AddExpenseCubit>().selectCategory(category);
              },
            );
          },
        );
      },
    );
  }
}
