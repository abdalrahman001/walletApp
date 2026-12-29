import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CommonTextWidget extends StatelessWidget {
  final String text;

  final double? size;

  final FontWeight? weight;

  final Color? color;

  final int? maxLines;

  final TextAlign? align;

  final double? lineHeight;

  final bool wrap;

  const CommonTextWidget(
      this.text, {
        this.maxLines,
        super.key,
        this.size,
        this.weight,
        this.color,
        this.align,
        this.lineHeight, this.wrap=false,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.cairo(
        height: lineHeight,
        fontSize: size??12,
        fontWeight: weight,
        color: color??Colors.black,
      ),
      overflow: wrap?TextOverflow.visible:TextOverflow.ellipsis,
      maxLines: maxLines,
      softWrap: true,
      textAlign: align,

    );
  }
}
