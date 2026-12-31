import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/features/add_expence/presentation/cubit/add_expence_cubit.dart';

import 'KeypadButton.dart';

class ExpenseKeypad extends StatelessWidget {
  const ExpenseKeypad({super.key});

  static const List<String> _keys = [
    '1', '2', '3',
    '4', '5', '6',
    '7', '8', '9',
    'backspace', '0', ".",
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: _keys.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 8.h,
        crossAxisSpacing: 10.w,
        mainAxisExtent: 42.h,
      ),
      itemBuilder: (context, index) {
        final key = _keys[index];

        return KeypadButton(
          label: key == "backspace" ? '' : key,
          icon: key == "backspace" ? Icons.backspace_outlined : null,
          onTap: () {
            context.read<AddExpenseCubit>().onKeyTap(key);
          },
        );
      },
    );
  }
}
