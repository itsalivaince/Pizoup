import 'package:flutter/material.dart';

Widget Textbutton({
  double? height,
  Color? Ccolor,
  double? width,
  double? bwidth,
  Color? Bcolor,
  double? Bradius,
  String? text,
  VoidCallback? onPressed,
  FontWeight? fontWeight,
  double? fontSize,
  Color? fcolor,
}) {
  return Container(
    padding: EdgeInsets.zero,
    height: height,
    width: width,
    decoration: BoxDecoration(
      color: Ccolor,
      border: Border.all(width: bwidth ?? 0, color: Bcolor ?? Colors.black),
      borderRadius: BorderRadius.circular(Bradius ?? 0),
    ),
    child: TextButton(
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero, 
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: onPressed,
      child: Text(
        text ?? "",
        style: TextStyle(
          fontWeight: fontWeight,
          fontSize: fontSize,
          color: fcolor,
        ),
      ),
    ),
  );
}