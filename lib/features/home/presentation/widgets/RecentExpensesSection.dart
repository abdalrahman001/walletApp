import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';

import 'RecentExpenseItem.dart';

class RecentExpensesSection extends StatelessWidget {
  const RecentExpensesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          elevation: 0.2,
          child: Column(
            children: const [
              RecentExpenseItem(
                title: 'أكل',
                subtitle: 'غداء في وسط البلد',
                amount: '185 ج.م',
                icon: Icons.restaurant,
                iconColor: Color(0xFFFFA726),
              ),

              RecentExpenseItem(
                title: 'مواصلات',
                subtitle: 'أوبر للمطار',
                amount: '240 ج.م',
                icon: Icons.directions_car,
                iconColor: Color(0xFF4F83FF),
              ),

              RecentExpenseItem(
                title: 'فواتير',
                subtitle: 'فاتورة الكهرباء',
                amount: '620 ج.م',
                icon: Icons.receipt_long,
                iconColor: Color(0xFF8B5CF6),
              ),

              RecentExpenseItem(
                title: 'تسوق',
                subtitle: 'سوبر ماركت الأسبوعي',
                amount: '540 ج.م',
                icon: Icons.shopping_bag,
                iconColor: Color(0xFFEC4899),
              ),

              RecentExpenseItem(
                title: 'صحة',
                subtitle: 'أدوية من الصيدلية',
                amount: '165 ج.م',
                icon: Icons.medical_services,
                iconColor: Color(0xFFFF5252),
                showDivider: false,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
