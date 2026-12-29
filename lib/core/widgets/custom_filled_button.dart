import 'package:flutter/material.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';

class CustomFilledButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? color;
  final Widget? widget;

  final double? width;
  final double? height;

  final EdgeInsetsGeometry? padding;

  final bool isLoading;

  const CustomFilledButton({
    super.key,
    this.onPressed,
    this.color,
    this.widget,
    this.width,
    this.height,
    this.padding,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: FilledButton(
        onPressed: isLoading ? null : (onPressed ?? () {}),
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10).r,
          ),
          backgroundColor: color,
          disabledBackgroundColor: Colors.grey,
          padding: padding,
        ),
        child: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(),
              )
            : widget,
      ),
    );
  }
}
