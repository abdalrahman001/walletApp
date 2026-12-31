import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:walletapp/core/themes/colors.dart';
import 'package:walletapp/core/widgets/common_text_widget.dart';

class KeypadButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onTap;

  const KeypadButton({
    super.key,
    this.label = '',
    this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12.r),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: textFieldBorderColor),
          ),
          child: Center(
            child: icon != null
                ? Transform.flip(
                    flipX: true,
                    child: Icon(icon, size: 20.sp, color: Colors.black),
                  )
                : CommonTextWidget(label, size: 18.sp, weight: FontWeight.w600),
          ),
        ),
      ),
    );
  }
}
