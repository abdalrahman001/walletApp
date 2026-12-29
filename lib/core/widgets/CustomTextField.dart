import 'package:flutter/material.dart';
import 'package:flutter/src/services/text_formatter.dart';
import 'package:flutter_screenutil_plus/flutter_screenutil_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:walletapp/core/themes/colors.dart';

class CustomTextField extends StatefulWidget {
  final String? hintText;
  final Color? color;
  final bool isPassword;
  final Widget? suffixIcon;
  bool hidden;
  final double? height;
  final FormFieldValidator<String>? validator;
  final TextEditingController? controller;
  final Widget? prefixIcon;
  final double? borderRadius;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final bool readOnly;
  final VoidCallback? onTap;
  final ValueChanged<String>? onChanged;
  final double? width;

  bool? isDense;

  EdgeInsetsGeometry? contentPadding;

  double? cursorHeight;

  double? size;

  CustomTextField({
    super.key,
    this.hintText,
    this.color,
    this.suffixIcon,
    this.isPassword = false,
    this.hidden = true,
    this.height,
    this.validator,
    this.controller,
    this.prefixIcon,
    this.borderRadius,
    this.keyboardType,
    this.inputFormatters,
    this.readOnly = false,
    this.onTap,
    this.onChanged,
    this.width,
    this.isDense,
    this.contentPadding,
    this.cursorHeight,
    this.size,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: TextFormField(
        cursorHeight:widget.cursorHeight?? 25.h,
        inputFormatters: widget.inputFormatters,
        keyboardType: widget.keyboardType,
        autovalidateMode: AutovalidateMode.onUserInteractionIfError,
        controller: widget.controller,
        validator: widget.validator,
        readOnly: widget.readOnly,
        onTap: widget.onTap,
        onChanged: widget.onChanged,
        decoration: InputDecoration(
          isDense: widget.isDense??true,
          prefixIconConstraints: BoxConstraints(
            maxWidth: 100.w,
            maxHeight: 20.h,
          ),
          prefixIcon: widget.prefixIcon,
          contentPadding: widget.contentPadding??EdgeInsets.all(7).dm,
          hintStyle: GoogleFonts.cairo(color: Colors.black,fontSize: widget.size??15.sp),
          filled: true,
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12).r,
          ),
          fillColor: widget.color,
          hintText: widget.hintText,
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red, width: 1),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12).r,
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red, width: 1),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12).r,
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: primaryColor, width: 1),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12).r,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: textFieldBorderColor, width: 1),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12).r,
          ),
          suffixIconConstraints: BoxConstraints(
            maxWidth: 100.w,
            maxHeight: 40.h,
          ),
          suffixIcon:
              widget.suffixIcon ??
              (widget.isPassword
                  ? widget.hidden
                        ? IconButton(
                            style: IconButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            onPressed: () {
                              setState(() {
                                widget.hidden = !widget.hidden;
                              });
                            },
                            icon: Icon(
                              Icons.visibility_off_outlined,
                              color: Colors.black,
                            ),
                          )
                        : IconButton(
                            style: IconButton.styleFrom(
                              padding: EdgeInsets.zero,
                            ),
                            onPressed: () {
                              setState(() {
                                widget.hidden = !widget.hidden;
                              });
                            },
                            icon: Icon(
                              Icons.visibility_outlined,

                              color: Colors.black,
                            ),
                          )
                  : null),
        ),
        obscureText:(widget.isPassword)? widget.hidden:false,
      ),
    );
  }
}
