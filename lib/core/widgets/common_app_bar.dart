import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';


class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget title;

  final List<Widget>? actions;

  final Widget? leading;

  final double? height;

  final double? leadingWidth;

  final double? titleSpacing;

  final double? toolbarHeight;

  final bool centerTitle;

  final EdgeInsetsGeometry? actionsPadding;

  const CommonAppBar({
    super.key,
    required this.title,
    this.actions,
    this.leading,
    this.height,
    this.leadingWidth,
    this.titleSpacing,
    this.toolbarHeight,
    this.centerTitle = true,
    this.actionsPadding,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.white,
        statusBarIconBrightness: Brightness.dark,
      ),
      centerTitle: centerTitle,
      leadingWidth: leadingWidth,
      titleSpacing: titleSpacing,
      toolbarHeight: toolbarHeight,
      leading: leading,
      title: title,
      actions: actions,
      actionsPadding: actionsPadding ?? EdgeInsets.only(right: 20).dm,
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? kToolbarHeight);
}
