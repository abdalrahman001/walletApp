import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';
import 'package:walletapp/features/home/data/models/ExpenseCategory.dart';

class ExpenseCategoryChip extends StatelessWidget {
  final ExpenseCategory category;
  final bool selected;
  final ValueChanged<bool>? onSelected;

  const ExpenseCategoryChip({
    super.key,
    required this.category,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      selected: selected,
      onSelected: onSelected,
      showCheckmark: false,
      padding: EdgeInsets.zero,
      labelPadding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      selectedColor: primaryColor.withAlpha(30),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: BorderSide(
          color: selected ? primaryColor : textFieldBorderColor,
          width: 1.5,
        ),
      ),
      label: SizedBox.expand(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(6).dm,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected
                    ? category.color
                    : category.color.withAlpha(38),
              ),
              child: Icon(
                category.iconData,
                size: 16.sp,
                color: selected ? Colors.white : category.color,
              ),
            ),
            SizedBox(height: 4.h),
            CommonTextWidget(
              category.name,
              size: 12.sp,
              weight: FontWeight.w600,
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}
